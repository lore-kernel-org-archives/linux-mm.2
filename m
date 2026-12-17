Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A1EFA606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 02:43:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=efgms3gX
Received: by kanga.kvack.org (Postfix)
	id 7FFB36B05B2; Wed, 16 Dec 2026 21:43:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7D6FC6B05B3; Wed, 16 Dec 2026 21:43:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6ED196B05B4; Wed, 16 Dec 2026 21:43:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 380126B05B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:43:49 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 081A91C2337
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:43:48 +0000 (UTC)
X-FDA: 85551929736.27.7E98C85
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	by imf21.hostedemail.com (Postfix) with ESMTP id 172EF1C0004
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:43:45 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=efgms3gX;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.53 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797475426;
	b=Kfv12DnftodnOocrPEHQ9R648aduse4bzklzkMs3a340Nxe5M+bk0aE6So+zjXOyQi3bRT
	V5EjQ9xpkg1UJv8Qr3muPWJFx7Babm2huWCqEfzY6oB4n0DRfSYax4Gj/Dtu2oI30Fv9HO
	p+7YX5xFdaMuLXQv+xyha3jubf0pJVY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797475426;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DrZye8i1AQFv6QyXiuqpL1FXcGfF06+3J4UenRqWhak=;
	b=qZPaK9aEJUpWZwpfBbBqaEf0YpW1XihYwudqzNkuCMKqUZF/vuyryNenwHW8nQ73pfsdSS
	//jNlewxcAW4gOZCDkKjSgSQoXjh3e0DWmLtIkEXls68A0Vji7OCQe9x7X6P2sfjQMHi/C
	qzDe/hLHZr8DKR36e7Pj+Dp2CLT9z2w=
ARC-Authentication-Results: i=2;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=efgms3gX;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.53 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48e47347279so127348f8f.1
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 18:43:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797475424; cv=none;
        d=google.com; s=arc-20260327;
        b=WXp6LoF9NJJSg9kGsBltz2ApXil/7T0AxOQ42kVz2A5Z2QKTWEmNt9Yi1rLcfSjYTI
         Rr372dssEXYZVfkLUO+yiTC78NOem87tNhU7/UbcNwlY68JZFP0NPXvYRD2oYM4uXNOY
         DDhB3vF4I1nfd3bKNkMFCAgaIgapbzoZPuNuh4j8huLMhytFsrTAPixMZEU1Bjd+CxpF
         cQfGkTaE1Dnn3r8tnHVmqzTWgSBcFLsVdMIc2NYOuq7KI34UH04J+OiEzSqXhyedABMh
         bPnEFhKbo1mkuY8v5siyEU3+VUBQSIsfrTq8UWI8ykfvrEhIB1/xXKnv7InaCQ15ujt+
         LfqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DrZye8i1AQFv6QyXiuqpL1FXcGfF06+3J4UenRqWhak=;
        fh=0IIAE9iaDMuPkHVTIWGGxnK8vgo16ou7moH6Gamupb4=;
        b=Y4J5ps6ioL2KXV1zYyOhPZFt/wJMUVvd1sEwNFB6mccG2RSGXG6D6lkIJjfCxKU69i
         lN1OlQ/bIMpx35byxPL3EW8o4+FTi0ilPmN0PyFJc96/YKAtm4QQlngfqFEfswoaKrxd
         kgq6Qma69c2GzjE2GQG3A6XS8CLznZEkjKVHaJwh/KTPnoeUiMWGI0BI3VA1h0mllqN2
         PDqUs/JA8YWQK98L5iyW3kokgVUN09XRX6rLjc8n/VglGIXEnSp6cwiGNAw6l6/4Zlr0
         LpgKgbMUkQDrTQ9oUsZlJNfD6jC90Scer5t/H5FOkpUCMJVtMPF+qmnI0Kv8AoTVOR5t
         tQBw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797475424; x=1798080224; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DrZye8i1AQFv6QyXiuqpL1FXcGfF06+3J4UenRqWhak=;
        b=efgms3gXoZdyls1Tq3v9YqWehw6SHAaObPEzyBDsrfoOreBOaAox642Skuz3xpMSvJ
         uYusZFERebD/LUH/blwhdBZa//MR/lfM1HRJT60D6n+9RwSf9NuT6zbgepev8X5b8weh
         y0+X4WbbRcFpokOSkIU/MHLt3xw/pAeoSqwQagvxUjQ2sBDo54HwhLtI1R33TRSYWy75
         +qhRwirUzTRpQVILx7b6zCAKsIiqwgLkEtfZN30UJY3GREwvE42Oq63BO19bQDjpP3QQ
         6I8V6AfjqUyCOpDLJP7UG7HS/+AdiL/pgZdcGIPY+kLsr/YPy6SnX/d/l6TEAIzjZbFK
         44hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797475424; x=1798080224;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DrZye8i1AQFv6QyXiuqpL1FXcGfF06+3J4UenRqWhak=;
        b=S//UCWxKRkaumsQLFDW8Z5dZCSG13rajdM7yibQKU1S/U0+mToE5WC/hNkawp7ldcW
         bYzvEr72QHUMwiTZ/bcbOnU2jyCq1e8YFI2gLXCcNUX8FM+SEREiMN25O9LIwZZ6Boy+
         7w9EcubYV49P8e0zqOgyxBq68Alp+u3d19GniLqjwyzDLykVrTDmPAm2d837fOsZ7Ine
         k7EYDesZwphpyYWltWaosMIB2joOjomISO3VNu9o52bucTMpPTTqIKp3TmrgX377n/Jz
         MNrmi5sq5Spcw/Wdmal3iZbqcKEw9XIKwuDD7UNVxswLLANHr/65roIWNr9a9eE7GzBp
         y80A==
X-Forwarded-Encrypted: i=1; AL+hErHRN8H9ZEu3Jf+niCFUciT2QBd5Ny+lPcV9OGn9eaBvnu7DnZKu1y4hpLsDNO2PLQZ+Xip3ncwLsg==@kvack.org
X-Gm-Message-State: AB4q+uE4TBXS/mTrUKBqelxG4wEOzyT4PlH08fiBxjJ4Wfs/4WkK1I89
	TWAh3O5hQDVMPBzCkJRnz4ON7lAD9AzU7FaiTGzbTP1cj81g3M10/q27HAmvHgNgAXCbVlOPApI
	x+37Ir80tt1Y0CLLEF5pFeNQxVtPzthU=
X-Gm-Gg: AZFdTZfvhgm3k0oNOqCFsPpfhmk2SZ+xenRC33ktPtjUTlvMnfbLvL8EVIEEe9pSWKm
	+N75aIsyI82XN9mHNT2Sbm8KVFq+eotri+l+CI6PY8Qf3fsOvqZgyL/fG61E0OTxYvMtiGdYOSM
	qEJSZAMNb48oSZse7bINCtkPlHtNgOit4s5j1O5ASqwpFkv5rQU9XOvEoGewUABZgoaZkO6jN2h
	3CQqGbGVUzGfin5ey34M3RnNBft7yDuADu5B0Tmq3KPZsIsFEKFXrjy84lJcchf5MfM5B9Hoa+1
	cmegtrxzybyIu9CaNVicbwrJDA1rfVZVOoOlXeuCKpV8zGtgMDpH2Lwly+67AEcLMTtTVrOOetE
	Hf73NFGvGzka3Xt+hb3HxILh6Cq6aG879pjmdqJYhJHYOcOAkONfPsWz0Ry4sfTyd5HDBeMy/JF
	lNhIO7Yo8RQAh3ZhEq9SqfBsryssEW2Tp7eN3vuon/rTTqIbeWRqMofDjRckjDuystgN3h7GAFj
	Yg=
X-Received: by 2002:a05:6000:4284:b0:4a7:8406:1e91 with SMTP id
 ffacd0b85a97d-4ec1cfe6046mr759086f8f.30.1797475424379; Wed, 16 Dec 2026
 18:43:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216154455.2928575-1-shakeel.butt@linux.dev>
In-Reply-To: <20261216154455.2928575-1-shakeel.butt@linux.dev>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 17 Dec 2026 09:43:32 +0700
X-Gm-Features: Aa3M54p0qnfXwNOrOeWpXY-f5XHfNhq9DIi47jsnL6AnthBMJC1q6Zzoj2_vFLc
Message-ID: <CAKEwX=M9N5kUBDkA+Egm-GovSvXUJr=Zv+q53N836p9K_OrDEQ@mail.gmail.com>
Subject: Re: [PATCH] mm: don't disable IRQs for swap cache removal in __remove_mapping()
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Vlastimil Babka <vbabka@kernel.org>, Kairui Song <kasong@tencent.com>, cgroups@vger.kernel.org, 
	linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Meta kernel team <kernel-team@meta.com>, 
	syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com, 
	Yosry Ahmed <yosry@kernel.org>, Masaharu Noguchi <nogunix@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: ot1wighm9mr9nhi8p3kzyowyazc3y3ao
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 172EF1C0004
X-Rspamd-Server: rspam07
X-HE-Tag: 1797475425-238070
X-HE-Meta: U2FsdGVkX1847aM4fwlRtGD5KFlgmSyUH4aNaaqHFTB7KbknTO6sxA868fGWDJSKuZK+wKXeo0kTkPbI8uQ6YRlL/K1AOFsfnTiNsCKXRL9T0zOnlW7Z04r+Jv0vO3MXwT3b9bwGenFn8JfFx8bZZbwZPsuPkZqL9ubwHaUb7xvpo70OeOPaQqc3sZkJwRamvlpU1Zw2Ol53keGocx185vKKZI3RRJa+FglW8WH3w6ndT7C4hmUljqEYMUv9B+C0OsUC7VaTXWo0V61jCb/0UI9j5ngZXIdDMX3AiIhYh7GMa2dKMDbUUj19mcdEoDctN5i6uoWDVltinDRoQSlDx/AhdOKdZYk/JbZLi0/xZsaSfHircIccugPE6A+XFwiyr786Q9UcnwPy28m22/8AQTTFWXm2M7aUtC81PlKRV5MOhb290rkEgcAF3GGub3erJ1aDXeu2hVY/z6kDU7LpQIYmKZ5Mu+13fWTrNAqXzyEUgnVLzdZanlt30HNA34CIl1PWQiDcfeZjjFtBA0nkjw1/v/BmzMOt2P/IQjHEryOcCBOVPLDoA9LAYdpL090qJ7uQcZwFPZbXDUjTM2n/VWAmxC18aCSCsnx0fBbCmAL8kl0lRxlI3CB3welGhh4u23VuTBnRMlYkSzenxE/059GCa+anMmp2OvDNmFe2iVQVcP6G1+5he72duyk7VFY7kJlw5wRoX2rne2fsftgZXFRbd8zckj+frlbxO6PDAqcPnyeiTdNpvFUgvREDJnWpGak4ve28VYUrde2HEawvJS77khFuIFs7ibereftaqLJPpDz3iT9F7fwpUaL4aot65xjeIFGqig8leuhLLyZbvYsCkwT9YvIjN/H2GAGsi7QPqVmh2lQy6k52u3XkURebKjU+FoE8ziLbb7VeVjUyJ936ciKAWAk2cOvNYiCLAoc7iRKI8l7A9/mplqUQ6hLCxwmOyEEhc96RB6uu8as
 EaO4UKnW
 E8paJ1nA+ptSIK4/XV5glYVdUYbwS5CMCxvAhiulXQg2yhzxa3fH99tq8y6eATwKqEleHWWv9KtcKJGbQdMyVHP151PZXhqHl3JD+kpMEeQa4ah2Hvlgy6SdKxypfbtpCHs7idL3w0qewxYijVcc1Uu2rB5x3QXA1i7OS57WySQ6okoCnvlRBiZyiHiw5MjifhHtMUqk23bQ9SQr8XnqXjWurt4n8+KtHhfJbRxLZDHK8dAkXTgKfWxaJmDXa80u/VpCfRMABr3as91hlnJjd1BsBMUMdmFUDi+Eau5n2OIUk4eCaIBLLibwflZU8eg9PclzeaPM6/9HpL0x9b2eTzPHHcjHNpBvZocASmpjc76xj8KEa9XNQLbzhluONfPEfUh1yGP8+u00nY9nuKa/uIogszqbhKkQqAuexmKC9AEhSwCkWuA3D1ORvwkPAoliy009jj5zgm77bxKZi1MFpjcaB7YeHR3slv979Y8g1uxTpAUJYT/TNNGPSi/v73eoYrYgI2XGbABLQRLfCaF4cuzkq43qkw6atV4wbU4/vL8riMOkrV0cMySFLkdY0PDxwyhWMu95AYI3fWiOdFiuxbZUJedCYUSLio/89GkPQnJqWdMBOcXLve06uxn1dOugwhnMGBQRZIWsqC8jUq7nZLeo90PR97cGlSXwZpiYeDFS0nROFVJqBT+1tZ3dUiydvNKhQx8cDs1P7Hq9h/r5KpD34mbdVbg1AC1Zyoexgb15Jxn3qxpUWdSkP89quOEqb3UpOmOYe/z9a8EnE3u5nKLvCqZYymD6j0HZFLEqA9C+wfFDcnun42w/8BogCnOaxL8bsh1nKLBL+vrIcu6MZ7JNMmf8R6Ra75bObGe3ER7Z0UxeYciQiFSLgtxJ4ZDVSFv8RP0ToxYl2HJ2LH9AUAeBgHVgDT3+8TBBJe9j7fqNvGrf3PZZ9mjf1QBwbtVv3TkcnVKzDcm5eSO3aZKVIVPHq1w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 10:45=E2=80=AFPM Shakeel Butt <shakeel.butt@linux.d=
ev> wrote:
>
> syzbot reported a lockdep warning in __zswap_pool_empty(). With IRQs
> disabled, __remove_mapping() can free swap entries through
> __swap_cache_do_del_folio() -> __swap_cluster_free_entries() ->
> zswap_invalidate(). When that drops the last reference to an old zswap
> pool, __zswap_pool_empty() calls xa_erase_bh(), and spin_unlock_bh()
> warns because IRQs are disabled.
>
> __remove_mapping() takes the swap cluster lock with IRQs disabled when
> it removes a swap cache folio. The lock itself doesn't need this, as it
> is never taken from IRQ context. The only reason is __memcg1_swapout(),
> which requires its caller to disable IRQs.
>
> Only one part of __memcg1_swapout() needs IRQs disabled: the update of
> the cgroup v1 per-CPU event counters in memcg1_charge_statistics() and
> memcg1_check_events(). They use non-atomic __this_cpu_*() operations,
> and the uncharge path can update the same counters from IRQ context.
> The rest of the function is safe with IRQs enabled.
>
> So disable IRQs around these updates inside __memcg1_swapout(), as
> memcg1_commit_charge() and memcg1_uncharge_batch() already do. This
> replaces preempt_disable_nested(), which was needed only on PREEMPT_RT
> where spin_lock_irq() does not disable IRQs, and
> VM_WARN_ON_IRQS_ENABLED(), which checked the caller.
>
> Then take the swap cluster lock in __remove_mapping() without disabling
> IRQs, and drop the IRQ requirement from the comments of
> __memcg1_swapout() and __swap_cache_del_folio(). Nothing else under the
> lock needs IRQs disabled. workingset_eviction() only does atomic
> updates, the swap cache stats use the IRQ-safe helpers, and
> swap_cache_del_folio() already calls __swap_cache_del_folio() with IRQs
> enabled. Reclaim now removes a swap cache folio with IRQs enabled,
> apart from the cgroup v1 event counter update.
>
> VM_WARN_ON_IRQS_ENABLED() has no users left. Remove it, together with
> CONFIG_DEBUG_VM_IRQSOFF, which only existed to enable it.
>
> Fixes: 2732acda82c9 ("mm, swap: use swap cache as the swap in synchronize=
 layer")
> Reported-by: syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D8c0d16449ca24f4c9d82
> Suggested-by: Yosry Ahmed <yosry@kernel.org>
> Tested-by: Masaharu Noguchi <nogunix@gmail.com>
> Cc: stable@vger.kernel.org

Reviewed-by: Nhat Pham <nphamcs@gmail.com>

