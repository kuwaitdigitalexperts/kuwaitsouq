<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\Ad;
use App\Models\Favorite;
use App\Models\SavedSearch;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class ListingWebController extends Controller
{
    /**
     * Listings tab screen (Screenshot 12)
     */
    public function index(Request $request)
    {
        $user = Auth::user();
        $isGuest = !$user;

        // Stats for authenticated user (or guest defaults)
        $myListingsCount = $user ? $user->ads()->where('status', 'active')->count() : 0;
        $totalViews = $user ? $user->ads()->sum('views_count') : 0;
        $userRating = $user ? ($user->rating ?? 0.0) : 5.0;
        $draftCount = $user ? $user->ads()->where('status', 'draft')->count() : 0;
        $favoriteCount = $user ? $user->favorites()->count() : 0;
        $savedSearchesCount = $user ? $user->savedSearches()->count() : 0;
        $jobAppsCount = $user ? ($user->job_applications_count ?? 0) : 0;

        // If specific subview requested e.g. "my-ads" or "favorites"
        $tab = $request->query('tab', 'overview');
        $ads = collect();

        if ($tab === 'my_ads' && $user) {
            $ads = $user->ads()->with('media', 'city')->latest()->paginate(10);
        } elseif ($tab === 'favorites' && $user) {
            $ads = Ad::whereIn('id', $user->favorites()->pluck('ad_id'))
                ->with('media', 'city')
                ->latest()
                ->paginate(10);
        }

        return view('web.listings.index', compact(
            'user',
            'isGuest',
            'myListingsCount',
            'totalViews',
            'userRating',
            'draftCount',
            'favoriteCount',
            'savedSearchesCount',
            'jobAppsCount',
            'tab',
            'ads'
        ));
    }
}
