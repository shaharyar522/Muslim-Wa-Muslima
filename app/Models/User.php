<?php

namespace App\Models;

use Carbon\Carbon;

// use Illuminate\Contracts\Auth\MustVerifyEmail;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;

class User extends Authenticatable
{
    /** @use HasFactory<\Database\Factories\UserFactory> */
    use HasFactory, Notifiable;

    /**
     * The attributes that are mass assignable.
     *
     * @var list<string>
     */

    protected $fillable = [
        'name',
        'email',
        'password',
        'gender',
        'age',
        'country',
        'city',
        'birthday',
        'relationship_status',
        'looking_for',
        'work_as',
        'education',
        'languages',
        'interests',
        'smoking',
        'eye_color',
        'religion',
        'cast',
        'last_seen',

    ];


    /**
     * The attributes that should be hidden for serialization.
     *
     * @var list<string>
     */
    protected $hidden = [
        'password',
        'remember_token',
    ];

    /**
     * Get the attributes that should be cast.
     *
     * @return array<string, string>
     */
    protected function casts(): array
    {
        return [
            'email_verified_at' => 'datetime',
            'password' => 'hashed',
            'last_seen' => 'datetime',
        ];
    }

    /**
     * Get all of the galleries f
     *
     * @return \Illuminate\Database\Eloquent\Relations\HasMany
     */
    public function galleries()
    {
        return $this->hasMany(Gallery::class, 'user_id', 'id');
    }

    // Friend requests sent by the user
    public function friendRequestsSent()
    {
        return $this->hasMany(Friend::class, 'request_from');
    }

    // Friend requests received by the user
    public function friendRequestsReceived()
    {
        return $this->hasMany(Friend::class, 'request_to');
    }


    public function sentMessages()
    {
        return $this->hasMany(Chat::class, 'sender_id');
    }

    public function receivedMessages()
    {
        return $this->hasMany(Chat::class, 'receiver_id');
    }

    // Users this user has blocked
    public function blockedUsers()
    {
        return $this->hasMany(Block::class, 'block_by');
    }

    // Users who have blocked this user
    public function blockedByUsers()
    {
        return $this->hasMany(Block::class, 'block_user');
    }


    public function isOnline()
    {
        return $this->last_seen && $this->last_seen->gt(Carbon::now()->subMinutes(5));
    }
}
