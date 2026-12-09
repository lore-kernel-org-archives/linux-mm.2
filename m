Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 02E00606A69E
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 12:49:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WZcjal8D
Received: by kanga.kvack.org (Postfix)
	id 03F1D6B05B1; Wed,  9 Dec 2026 07:49:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 017626B05B3; Wed,  9 Dec 2026 07:49:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E47966B05B4; Wed,  9 Dec 2026 07:49:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BC2496B05B1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:49:39 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id E6C8516039C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:49:37 +0000 (UTC)
X-FDA: 85524425994.11.62B2C70
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	by imf24.hostedemail.com (Postfix) with ESMTP id E907C180012
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:49:35 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=WZcjal8D;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf24.hostedemail.com: domain of glider@google.com designates 74.125.82.54 as permitted sender) smtp.mailfrom=glider@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796820576;
	b=Kugl6f7mmNVSnLYevLbTovoQPHciDd58IG/KJf9cKOxrSsdirz1paGnM5++DrYgZVhvzV5
	AY4JIN6XLLdIsaJ9yt55wnsYXppEGqnd9Pq7ZzXQ8/V6QVXpVLE4eXnkwVYv7hVCdhLY/6
	yqnXYvXWkDboEQdIoI0vIPf2gMFj6jI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796820576;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dhWXMIfRtG8wS0a2nVFmUI/iwtzxdAS/7KCPALbhx9w=;
	b=X2QXPi+oOTGeSTSkshOl4+841sf1H606TtPVnk5hSl1iEJpApU13+/5NEbSteGCu2phby6
	7ICC2R425TCuk2ZqzBp5+WLAzppc3M+DRDvakfuWequZj4tdURQ+qcMTYYWoUNLGgJV5SU
	cghWJVxK2xjR6uPDz7ZAlrcgU6yZtfQ=
ARC-Authentication-Results: i=2;
	imf24.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=WZcjal8D;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf24.hostedemail.com: domain of glider@google.com designates 74.125.82.54 as permitted sender) smtp.mailfrom=glider@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b589050416so1145833c88.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 04:49:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796820574; cv=none;
        d=google.com; s=arc-20260327;
        b=RIyAo8FXdwuPGiYL0u+uYbOkCFocDshZDuCiRAB51SHacmAv8qJIgDA+LsKkbLGGq6
         3jfFwlkZXn98tXBQKrvZtz6a7e0sZWqckUzK5rG79mp+Bz4t56Y4ThqTlisBlif2z7k4
         51wAr362r72fKbnfZOSAatyyZdIFF74Ug7Q7T6O+HytEokcVusqCO4Dg2igmzngw24Z6
         bQevUleBcLJTcrmviXJKIA2i22DE8pjd4qMVU36FR6NCfu6662be1HmpnIy6i4Kx6rtU
         i/FCjxoneum47kYyftcgpdw/C0O73JgCdMr8R+L78WerCAg8+W+3WZHkXRsQoDZofywb
         Svnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dhWXMIfRtG8wS0a2nVFmUI/iwtzxdAS/7KCPALbhx9w=;
        fh=NElslBeY92I1EQZSNpvLyeESArROP8ZaCnKXI/KHfGI=;
        b=cAx1vzCqEZyVeUR22r/UpVoRMpC4HnwSYDcpG2bjd+k+Y53CJSPrh18rkTxzQ0f26I
         SB2F2uz29kLoa9VbgYs57bwJ6Jd0BSl/lnxrHG8YQ88AlEqHnP+huPztl36k9kA4XUir
         bE5Fe7qwGW1qU6zPFME72YYb4kgongLmayvdetrnxDJIogH6AJJVHfnNXkGV8cgqPpy7
         PdUb5N0pjgCw5yDTw0xQWUuneHkqd8aMYAEZ8y/mF/3BkfpLWEjYD2BBWwZ9ia+mTmmb
         MXtaJQmjGuavka2kzpoofRmggd9ANw7c4KlCi5Pju4Mg8RGp7VVzBLBxEfF6iI9CI31l
         oIcw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796820574; x=1797425374; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dhWXMIfRtG8wS0a2nVFmUI/iwtzxdAS/7KCPALbhx9w=;
        b=WZcjal8DvY6X9+msF5447HKp/VIdJaezIK7KT5kEIJZaGZcTsKZEa1ENAhdACU/Ych
         3IBZ10enfXSyS+400fOIubbKZ8bJgRSilCBvE3nzr1UngFzZ55JpLmnp4d6NlFOXKv46
         hYaVq2wMT1Qk+mG+bonlrk/xEbDJdMpe55cOuG8Nz0Y4VqSLaZRDonkUvwTuRek8oB4w
         AcfWppLPBpwIR4WCecuJOP7mIzYY2+Od+6Gx/be4/ouKSC+Ayxot2NrAW+LgzeKXeuiT
         eoZWzBYpW6IB59x/isLY3qIONbgTsnk9V2X3wx3TF34lnjT9pd/w4aMvBfBkRxA6zvU+
         pnZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820574; x=1797425374;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dhWXMIfRtG8wS0a2nVFmUI/iwtzxdAS/7KCPALbhx9w=;
        b=04xvLYmmTjUqM/rxiIxx7sliLJ2iwFKhPTCAdZm72dvr1nrwZduMDlNqrYSfs2CmVx
         kINCf3uqWrrW8L4PqkBHCVZYDkr/aei0qY7ofJmzyb1BMBfxZH831eSykYYtY1ajkE4x
         pyNaxF6luN/OMB4frvskv9UZDJ6AWFRRyrd8obbgtRaAR44NA02DNHqzdRXKnX8Enthm
         jUydUUEwBz2shMCFD84Io3p0kQTKo7dM/kwDiEQHsSbwZj0kPmorbkvdlO3Wu2XYMAg6
         rQF3T4GYeJpl8pi+YBcPe5pKfe+xPSz/ymq7YiE1LvL0J02VVv5PYFk8zRp5xdyUd+VI
         Udlg==
X-Forwarded-Encrypted: i=1; AL+hErFI6XpIQcEdVp8mFGaXCsirUj3HpS6C2RCnjbvA952LqxJqwCoHLKZYnHltK6Ri5CZx18yqOJlNpA==@kvack.org
X-Gm-Message-State: APuU4Z/Sxr4LLLzl6wlus6Y7z81W7WYQhdhup1apaUyBbvHntwjvNLe6
	rKQYkJol5Hkm1Hu0mWUDFZDLPv/rtJ9U8u0cw4oaE9Fdh8TJJyjY7psWI09TmEa+PB/EJB6qneY
	Px6Ml7IbDpPqiqHbtHhqbpgfIMa/UOduhnDGRDeMq
X-Gm-Gg: AZFdTZcv6QGgk5u1db59ohoSZX1jSAEI5g+Xew2d01Lh4AMOIQVH62AY474Bf1irBlS
	+ca6nPkf6/f9OYkqxEIW1C/8mQ/w95rc1yiuDhHfi1MkFfgmQ7X1CjVPF2/MLglZOUbWM58Fecz
	vrZoPS2RdzRWNHVT5vjHROBM9iNVWMK4RAX8KBaXyO8DDfxtgJGAdFY646nqN5Hg1QLu3jBvgFB
	SB9xP9x9BhuaGN8Silsb/ysJwENRlANdjCqmSghtbjQvE9I/b0rjXrZqB6A75PY1fnlBS0xJagT
	o2cIS4K704T7cNH+qqu/2evCSypNZo2YVJz9fzLGEhHyY3Lv88/Z2n5YZCEAFF1UMUZg3Qfb0C+
	46J7M91sNx88HuT2JrIrhNA/fRiCK9ITRMgxiev2oB/cPnzg6GoXTLNItWYrQymSwSH3yXvdD7y
	GJNqO0SlrBEV5O
X-Received: by 2002:a05:701b:250e:b0:1b5:c931:c2e with SMTP id
 a92af1059eb24-1b5fe82cf48mr2116158c88.17.1796820573528; Wed, 09 Dec 2026
 04:49:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203092728.157806-1-hao.ge@linux.dev> <20261203092728.157806-5-hao.ge@linux.dev>
 <axksD0r1AqjKsBUx@milan>
In-Reply-To: <axksD0r1AqjKsBUx@milan>
From: Alexander Potapenko <glider@google.com>
Date: Wed, 9 Dec 2026 13:48:55 +0100
X-Gm-Features: Aa3M54pwo0t6_g6hOTKrSUrEE2WKNsFRNBT_Wpy_9tU-dzdsBEZc3FKwYnbXXgs
Message-ID: <CAG_fn=X4=u-84Gbc7yj-78+qv5KnO4-giKVyx22mZ5bwm6BGtA@mail.gmail.com>
Subject: Re: [PATCH v6 04/10] mm/kmsan: fix the metadata cache flush ordering
To: Uladzislau Rezki <urezki@gmail.com>, Hao Ge <hao.ge@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>, Dev Jain <dev.jain@arm.com>, 
	Andrew Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>, Dennis Zhou <dennis@kernel.org>, 
	Tejun Heo <tj@kernel.org>, Christoph Lameter <cl@gentwo.org>, linuxppc-dev@lists.ozlabs.org, 
	kasan-dev@googlegroups.com, linux-mm@kvack.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: E907C180012
X-Rspamd-Server: rspam03
X-Stat-Signature: brniyqk5higkmcrmad5kmdwbskb8njwy
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796820575-3014
X-HE-Meta: U2FsdGVkX1/Nyvor30Mhpua66H5XeTMZGHf9/JEwI2oj3nnWcQCxAS1yOX2OsP7BhGsmbAiGrbTM8QHEz+4KW7qKgfsAVRSiHv7sNVkf97AX1MMKK28sLmq+iV5rjjaXchd9e9WjJpQ6g1bLianq6BFNq/6RsaENAZb/ogO949nQt/BsMYB30f8HWgbN7bEij+9Qgcjp4RW8C68g3+3zzbrnA8J+VsMAyIUlWwCcO4EkIRsPUQT03BVY0/KJ+OZoF/q02mUXNfavqOa8M5AyVA+52UtjkQBVOBQxELFlJO7/qmHtKG15eQa4x/zt4Tj93VE1GPd1UgT1b/7DZ+poxSZBxyGu+0yl1/El+q3xrEdd5FNmemjeGUM7r+sjjmoSn2TUVEQanX7m2h1+2euQF4VqSsN3cMrIWbwD4WDud2KWLamVqRIhE/U1WIAjxmsa6mY+OWqdvCswkZxZvq/lS0AT+DJMJ7cGLGs+v0gxATTolBJ3EYjV4tr4CC9Mcu4+PZltGhGimAwcdblCapJpca8+dMfIRoXEFla9cnPBx2CF284t2N4+iat1bdxWd9sMEYubbHqe0NO3HZrpbpTntF9gTwOD65T58ulwIqHeecFi0vsgLcFKTGGUAsi7uIB3bGK9Az+jY/gjoIDs81WGhTb9Z+f8pJN371VX7oNOIZkir3l/mSc3WY8Ahq9oh/ZAgtkX61RijvznlaGcjETL+yB7jbzse5k1txN6L9MIeHeqprCUuUrKI/UR0h1plpgRC4qIMJPzYSDszJGVvTVJ7YBg+VxBk0n9k1g2RlJ7JB9enXOGuNyPhp68IJkXOLhFEnI3BznsTR4kLjxrJTk/NEwQgnuMbzNHdyMDDZ93P5nD9slk8kxUspzGyzMi5SNX7ToVsB0JuNZPYqxVxP5frnt4A7hJyaL8FUBAj7dI12kfF2nomiQ/4hTZbrAm8F2Hqs/ZLC/2+4LPE/+2eEg
 vyk+oU/g
 60rXAr+9iWVW1baTryz6Zt1umdzl0lUwwrMzGU/judKxoMRBziONWK5pSKt6Dmx/vcO5elPPOvWh+wuWxNDQOlgDOjAVG3ceRyeKkj7wrOdtTfrEB4LoI3/3p7Qa5MfZuGhh7F9FhpqzqBHZ5RQlKaF3FKzCW45HLyko7n0R8QVa0g9Bw2P2uxa8NT0zlGm305aIdZSqbtg4oX9H3a3riR3bbLtc4I+wddoQaBYjqs/CvA3gfv8uD0qkQTtdS6Sx5kohV9oq8oN/TzwGlEd93e+7fvuXVLFvk2nSx602exGghbcresx6TqFYwhSxTBgNzM3rWuFHqaYU3MjKSM7Br0D0UzYJ6ruaKvxGHi3dztdU6WJxLLEtPoF3O3nP6y5zD9s3Zaom/RRWWTW0e6ztn/GDHLfwJ0tSjk9fqo1j2TJbe87+RNXdrwjHVy8ebdwQ/J1wnLuve37PwjqJTgV3OKoJQGxODlGjaEeHDqIiscv/Zcb5tniP9zVLYlOYevTV10vG5H0pDx13JYYMYA5+Gp/IOooDtxtkeO3u7y8iNK2mOIR0YlOwXBWdx/8wqvpMdgRkVTtcYREA5hCY6EQLPFr37V6JlZcpsea/P
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 11:23=E2=80=AFAM Uladzislau Rezki <urezki@gmail.com>=
 wrote:
>
> On Thu, Dec 03, 2026 at 05:27:22PM +0800, Hao Ge wrote:
> > kmsan_vunmap_range_noflush(), kmsan_iounmap_page_range() and the
> > error cleanup of kmsan_ioremap_page_range() all call
> > flush_cache_vmap() after the page tables were cleared.
> > Documentation/core-api/cachetlb.rst is explicit about the order.
> >
> >     6) void flush_cache_vmap(unsigned long start, unsigned long end)
> >        void flush_cache_vunmap(unsigned long start, unsigned long end)
> >
> >        The first of these two routines is invoked after vmap_range()
> >        has installed the page table entries.  The second is invoked
> >        before vunmap_range() deletes the page table entries.
> >
> > Switch the teardown paths to flush_cache_vunmap() before clearing
> > the PTEs, and before the metadata pages are freed: a dirty cache line o=
f
> > a freed page may be written back after the page has been handed out to
> > somebody else. The iounmap side does the flush inside
> > kmsan_iounmap_pages(). The successful install path of
> > kmsan_ioremap_page_range() keeps its flush_cache_vmap(), as it runs
> > after the install.
> >
> > Fixes: b073d7f8aee4 ("mm: kmsan: maintain KMSAN metadata for page opera=
tions")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Hao Ge <hao.ge@linux.dev>

Hi Uladzislau, Hao,

The code change looks good to me: calling flush_cache_vmap() after
unmapping was a copy-paste mistake.

But since KMSAN currently only supports x86_64 and s390, where both
flush_cache_vmap() and flush_cache_vunmap() are no-ops, we probably do
not need Cc: stable@vger.kernel.org (and you can mention in the patch
description that there's no current bug per se).

With Cc: stable dropped:

Acked-by: Alexander Potapenko <glider@google.com>

Thanks,
Alex

