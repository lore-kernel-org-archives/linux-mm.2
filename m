Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 34D93606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 16:32:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=crusoe.ai header.i=@crusoe.ai header.a=rsa-sha256 header.s=google header.b=HX6Jvj73
Received: by kanga.kvack.org (Postfix)
	id 4A5A76B05B3; Wed,  9 Dec 2026 11:32:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 47C7B6B05B4; Wed,  9 Dec 2026 11:32:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3929D6B05B5; Wed,  9 Dec 2026 11:32:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 18BBE6B05B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:32:56 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D246F160455
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:32:54 +0000 (UTC)
X-FDA: 85524988668.13.C00A772
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	by imf24.hostedemail.com (Postfix) with ESMTP id B3297180008
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:32:52 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=crusoe.ai header.s=google header.b=HX6Jvj73;
	dmarc=pass (policy=quarantine) header.from=crusoe.ai;
	spf=pass (imf24.hostedemail.com: domain of arijit.desai@crusoe.ai designates 209.85.167.45 as permitted sender) smtp.mailfrom=arijit.desai@crusoe.ai;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796833972;
	b=kXdCbwGFBCnLjsz+i4OsTO4nZthDA/wn4Rto9INWB4Z1MSsoLebGYrY9xuD+tusgQQZQVY
	YOvU7p8aMcgV3SpNH29Xabx2aN2JMBw74jD9XtoG3uokOfD1B02bKNqiHskqouqSHhAt5T
	Xg5hhNJXhfPrt56NRMiJh4RDhU4obWg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796833972;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=y1/RfvtMVZzhqdUkAPnSNnyG7Dt2svUY0VSna2WJeos=;
	b=T//9VgtP0KWkVDwUUMyZdVfZr9QzN2eObMcbjz59+2HiSQlKpb4HTZJ9lJS3e5QHSsj4AK
	nWWo4ac8Gn8etTk/mK4KAB75hRZITHgRCgdzSvUw6tLiNJSa8K51W0YNpybOqaqE7e+4qW
	U4sudZ3JTQQWTF1fMGzgLthfZ53Q5UM=
ARC-Authentication-Results: i=2;
	imf24.hostedemail.com;
	dkim=pass header.d=crusoe.ai header.s=google header.b=HX6Jvj73;
	dmarc=pass (policy=quarantine) header.from=crusoe.ai;
	spf=pass (imf24.hostedemail.com: domain of arijit.desai@crusoe.ai designates 209.85.167.45 as permitted sender) smtp.mailfrom=arijit.desai@crusoe.ai;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c39f9b64c2so22788e87.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 08:32:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796833971; cv=none;
        d=google.com; s=arc-20260327;
        b=oJbIj9inOPiXAlhRMXVB5lLPSwB2YIUX0MLDNLC0ldDAqTbjH2HjBbB/IJduPoI1d+
         YfuBmFRN28KzV0DxvwwGrWbInLVjuVXyyFU1H4l/K1p4pUEP1mX3FBr7PnLJZSUjCx3o
         5dIQ/wSaZIGc7mDjvC93mku2sIJVaWCKrvMyME7BxnUbKA0W3ie34krhJzWzwuJAAt4U
         BkWYnYhHXnauEjPRCNZj4lu0L0KJ78GyRmbrUo3TgzqFWLsNbA2D11v6hJX4ixBDRyfV
         rigzpVtnWeaSp4cblWwtfDWdjddjD9H4Gm/4bQW58Kx7IoLDd6iOcJTrwsDD0gEmyX5G
         nPhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=y1/RfvtMVZzhqdUkAPnSNnyG7Dt2svUY0VSna2WJeos=;
        fh=ao+Iyh7CsfWgSouiyqoQ3WF2tSOsECuNDnlIiMCuT/0=;
        b=kzDOG81clBh/ipGf+bg2Zhjm+l1MZ96kHARgK2ChA59iZnDXwIeVhIXzW3WkuB8lAG
         +gCYUkY83deG5ApSV1B9w1qc5gydI33zox1x8YnvgeGYy8sBlpxtsDj4TT0k1Oi4GEmM
         JN2NVGuFt7Ofg7RqegP+r5d9a+sVRXIQSuP3YOZ/ARbs1R9F7G+eWTM9+W8Le20WHhTg
         40J8mtAvOFzWV+CxMekqgl9VaFSI2u0ZPi1YbeQK3XrUVxeI/wokp3JADNuUtVOzwSvD
         mfl9uM8aOHo9w2YLInvuQuKTGLzkIbrgOa6uSUMWHcxclKtpmrTu8beB04g0qWgKBGg1
         dHGg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=crusoe.ai; s=google; t=1796833971; x=1797438771; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y1/RfvtMVZzhqdUkAPnSNnyG7Dt2svUY0VSna2WJeos=;
        b=HX6Jvj73HIddHuG/7XnnBflE0+wwJXSIQswlcf0Jd5vL2wsIBeoJkQYUxozbdfpVUV
         38QXXX/nQNKZnPpVNGYq2t9nOjnIbJ1+QlsfYgTnfrQbrDBJgaZqXnDMz2V8VzFZqeWi
         y379nDppZiwZyPolB87jxnxUIIzURX9LE3nOR+GwTj/QB8p8sJKPrn1nn/Xr6TBljSSm
         h32kS4fTg9Fj71g9naHpTWcNNM62TKZRXua6LYD2rLV92ltoriA3WQ97CQtnorEecIZ8
         mOiFXikk2U3e5d9o0MDObOWkpdODWXtGj5AHinHA0UEhUm4/pZS/vDrURFkxzRI0wCB9
         3Ztg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833971; x=1797438771;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y1/RfvtMVZzhqdUkAPnSNnyG7Dt2svUY0VSna2WJeos=;
        b=bbUK4Djgi38BXefcvUyz7NZ6rOFoQzynyI5P9mwyJDPBaYVpiq4eJZldHHO8gjlZkL
         CiUORQSIiY8kKEFyzLf67dX6LIpR8UeDE2lhx6sG1t0uQjEupMLCqvZNWduDfWJp+uGd
         rQpZKGt4yAyL+3JYOLv1ybhuCQXV58u2CX8U/PDZK199/sJFWGAK1kEl7qV+2UQVHge7
         2Z5CeSvCvfcvQ7p6+5L99PArxrQ3ujdUZbUMMa/XENZK5mFMa2M+BEHYMT0lJH37g+xT
         nMpx91g+D2N7HxqmltttCEqvi7FFeJquKi0ry9Aw+eHrVyi4zaKoSGCi347CsMAAaf4A
         v1uQ==
X-Forwarded-Encrypted: i=1; AL+hErGTuAXjUN8bOQu91JihRwkKyzLv5YnSCFhGvDS4W6qs25VfZTrH4tHhSMyByjkbfxVAMrebEQFKYQ==@kvack.org
X-Gm-Message-State: AB4q+uEpXp21ikksClRzMk4GsA1T67NeXQAaZcrtGI+7KLjvIGN7aiKU
	3+6uPDPs6mJvqRnlLUeaDJrsvWP1SCr+E184z0zy361lzZ6hgKGY7a30xuXe6KGzgdQmdPZbM1b
	UJRldTuXKmvd+Uxv6ov7tDxURBKUU+5mgKj4V4jx+6Q==
X-Gm-Gg: AZFdTZf53P03V3dj3+GA3Q8tfM31QxgS6fsLpcVF4cDwMZhnEfXq0nuzE4BazTl7xxq
	8nlWM6/lT7IWJWZKBpgL1Vg6Ch3iYNBXMF9M8C+7DTgrmgyqasbs/vkZ9yunlJdbfqHvmNS5/de
	RrARccLvX6xTK9FMZHtnGw7GIHdew1Wv22IBsyGMKpj8CiQDxtd/Z3bV/6lWeENAYj+5sghWS7p
	EUskInTCN449Orx4UNFOCx/KpG2E3QlraKCsfW0ORnDiTZVfYRQSpAxdbvVIkyDLzx4BYyTWpqV
	r3TrJjZ2pLUS6GCOyCKjzvcLPG9XACRyvo7NAOMgybmd+C5OVZYidlyPzP/1uV86EVDgVP39NsN
	22TTGXsLYRN5Cubx6ce9NiYDCC06028SJIQ8rkboN1/gd5d9dj59QUb4I5SwMfffLha+MDLQ=
X-Received: by 2002:a05:6512:234b:b0:5c3:6228:46a0 with SMTP id
 2adb3069b0e04-5c418eacc02mr5478e87.1.1796833970883; Wed, 09 Dec 2026 08:32:50
 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAFb32_CnxpWywxFYmhH5BZqxx1CoYZ9XmJtDWqyyCm5TsN6dUg@mail.gmail.com>
 <179681450814.135692.1840946302951004101.b4-reply@b4> <179683307705.459353.15076767731974111661.b4-reply@b4>
In-Reply-To: <179683307705.459353.15076767731974111661.b4-reply@b4>
From: Arijit Desai <arijit.desai@crusoe.ai>
Date: Wed, 9 Dec 2026 08:32:39 -0800
X-Gm-Features: Aa3M54p7g_xyAaHVgUj5wIg8EYz_S_gjkd0wuRlwmOGXJe9100FflYYOw6i0jxc
Message-ID: <CAFb32_DRLVQL-nfzvQjWfz+=5XSnvW2WmKM8LG4CKKVujUzAMw@mail.gmail.com>
Subject: Re: MGLRU: memory PSI misses swap-ins of repeatedly paged-out memory
To: Aveline Noir <jm5905938@gmail.com>
Cc: damon@lists.linux.dev, hannes@cmpxchg.org, 
	Kairui Song <kasong@tencent.com>, linux-mm@kvack.org, ryncsn@gmail.com, sj@kernel.org, 
	yuzhao@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: 85km4e9gnacsyipz6b7d5ujbf9qs13dz
X-Rspamd-Queue-Id: B3297180008
X-HE-Tag: 1796833972-255724
X-HE-Meta: U2FsdGVkX19cQEp1q6pDHmOr1eqEyHho3ZxspbebR4RDFJh/C2+NaSjcoHT6CRClXtNhKGNFPj4fWrrGt7aN9cQWxsxjmNFtu966cGoZbN0Lpxcw1fCGzILmuY7M7es2pH2PoYg9Ce68iUKX2M1eIYRNZP/ttmKvWBWK2dcxiqopxHLzCxUPwVjfyBtbG5pPVdSLPvhvV9dFXwEWfRI7LovONMnpMlPk4ecTCrVdRgTPCSKf1/Nkj+vpTs/wWvMtznqD3wCxrfTw+ANCo3L9SOr1aCayAYJGmhaMRvBWa1f8q8Ey2TWpFbT6Zy5qTEyJClE/McOvuqZVvX3BaKIBWqjZl4+FuQ06Th7PKpSQhzmhcYUAKBqWhQwnOYj1iSaFlNYqBsRQg9kJRMmVBXNR08hl2PBAqEnCppleSjDphgo+Zbcd1TZyRrMdhG4tQqCxMWJ5IZXPDAo4xg2l068PSEklIEcUAUJB8vAhPZVLfv+z+Xe7dPr4/KWahgxRS7+g7UHdMEYvNbIKxmyZtWR4VUtc+9jn/i3xjy7vh1ksu9hBp/V/4CPfzEKedtqAHtgmiEN7BUeF+/B/n/zrmgKe1fGSay2fibUq5hpqoAPA8/R10gnWq+aFzgvAswGRD6ntfTDjVTd41dg2qyT1gVIs6kfn8plr2WgEo5LKdatUoRzTfNJBOXHl0KRHWtUZa1d8DT4jIDvLQegNRT2db8B0Sqc30MU7qn8/SsRae5DxL72BSjnpFXFkzi0PirEo6/u2rsgAHy7WPpTpRXS0z1kf40GyRTz3hcI9T88+cYa8VT+BC860gbYidoncUmglaWOrhR5xiM+XDupPtNCIriycjSQ/RKOESuOwnwdGAYOzqlZZCo0xIE3Kn3eEd0XJdwQgFQZdXC8absKhR+VRoZruzSeSStmy0oyJLJHoUhR9GSjzF+ZigMPevscVCGnIkIdyhYnJicsG6NEFOkew2L7
 JgxsF6eg
 bVrhE/g0nC+hoy7+uuVgHXqwFi5zd3svxJYXX8oukHBNk6tQdR3/WviqetXQXlUSQOuQUopff/rybQ2qydG3mba/BxssJWc+tjz/E5B8fZGgWh51q5aJYaWMAMjHji9h37Y7zsck4za4AiMXybxMCMdmWDnzv34CUzRlrKvjyRhqyuTAqeNYgJTAW9pAYtH3Z7zK4Q5wiB/tMROTi4eGSmE2x2UVHhSgsPB1QX1Ej8zoDLeFRU8gQ4gpnrEZLJXTo/fJtmSWL5cvD2NAEgV44NfrZ6bZQSVzuCZbUY9oTnDtB1JENIznKUdu/w7YI+7DISN+xQtxi7QIu5TfgVO9rOb/b/FCvK1ZIqalHUnubxAaz5krKziZfm0kITLDB5G6R0UPd9v6bZCLV1k6dLLeQCZGgaEuQkGl00BZIl0C+KK00FwQnQnV9bgDnArteZi91ZCcoOzX7HmHRRxLOrLp7sIaD1mVA3K7qWmT22FxJBdhoi4I=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> 1) Count the next swap-in after one recent refault, like the classic
>    LRU does. This also counts some read-once pages.
> 2) Add a separate access check between the two pageouts.
>
> Which one would you prefer? Looking forward to your thoughts.

Thanks Aveline, good to know the active filter breaks for the same
reason as the PSI issue I hit.

I tried something close to 1): on MGLRU, treat a folio as active if it
is in one of the two youngest generations. A page read back from swap
lands there, so the next pageout keeps the workingset mark. I used it
at the two madvise sites and in damon_pa_pageout().

On mm-new it made MGLRU count every round on all four paths. On Redis,
swap-ins dropped from ~500k to ~20k and p99 from ~0.9 to ~0.4 ms.

Ported to FG v8, MADV_PAGEOUT and DAMOS vaddr also count every round.
DAMON_RECLAIM counts only about a third (one early run): folios it
fails to reclaim seem to go back to the oldest generation, so the
check misses them. I'll follow up with a table.

So 1) seems to work for madvise, but it also counts round 1 and braked
harder than the classic LRU on Redis. The failed-reclaim case makes me
think 2) may be needed too.

Happy to turn it into a patch, and to share the diff and test.

Thanks,
Arijit

On Wed, Dec 9, 2026 at 8:23=E2=80=AFAM Aveline Noir <jm5905938@gmail.com> w=
rote:
>
> Hi all,
>
> I looked into this a bit more.
>
> On Wed, 09 Dec 2026 22:08:28 +1100 Aveline Noir wrote:
>
> > That matches current mm-new (fb7215802075), which has the MGLRU-FG v8
> > refs rework; PSI still stays at 0 there.
>
> This also happens without DAMON. On mainline and on mm-unstable with
> FG v9, repeated MADV_PAGEOUT and process_madvise() on MGLRU leave PSI
> at 0 on readback. memory.reclaim doesn't have this problem.
>
> > I've tried a few approaches, but this seems trickier than it looks...
>
> Without a scan between two pageouts, a page read back once and a page
> used heavily after readback look the same to the kernel. So I see two
> options:
>
> 1) Count the next swap-in after one recent refault, like the classic
>    LRU does. This also counts some read-once pages.
> 2) Add a separate access check between the two pageouts.
>
> Which one would you prefer? Looking forward to your thoughts.
>
> Thanks,
> Aveline Noir

