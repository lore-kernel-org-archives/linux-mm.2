Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B14FB606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 05:46:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Km12LNKy
Received: by kanga.kvack.org (Postfix)
	id CAE626B05B4; Mon, 14 Dec 2026 00:46:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C607B6B05B5; Mon, 14 Dec 2026 00:46:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B50A56B05B6; Mon, 14 Dec 2026 00:46:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 943A46B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 00:46:17 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id AAEFA16025D
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:46:16 +0000 (UTC)
X-FDA: 85541503152.08.4653C1A
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	by imf08.hostedemail.com (Postfix) with ESMTP id D058B16000A
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:46:14 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=Km12LNKy;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf08.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.179 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797227174;
	b=jEJb80oml48Sk7WI0l0V90H5Booii9rdjH/YcIuVB7PzYmuXxiYJx/G9UN+BTI7pF/R7kp
	m072LyHscEeXE4DTKGKJe1MriCFiWLbpE3cG6OlojHldy9y74WALwsSaf3yhKUSbzo6qyL
	APW+Yo2mM9VLf5JMM/tsbyqm358UZOk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797227174;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zPVTFOVsI0MxDWbqekrMe6LbQOOwtw0OB3BfTIvEGcE=;
	b=tPmJNyKDlts4h0LdHKI7vAtsWlbXOsjVlFDCSaDtJT6CrAkbP8MKGHWEdRjKBVJIQXh3aK
	dnjvMi45EZlCJNsblEMxXUa9t6jcSKrMLmCeCCyj8squdbWkL8vFwC318blOsy9usvASpb
	KhLF3osWNhjpoPSkf+HfezTPsaKUvJU=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=Km12LNKy;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf08.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.179 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3869f03af6aso3422455eec.1
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797227174; x=1797831974; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zPVTFOVsI0MxDWbqekrMe6LbQOOwtw0OB3BfTIvEGcE=;
        b=Km12LNKy0dAo9MKsDTBeTShqaNr+PcjvZHLU7BBQMc8XTI0Wd0z3genvYQfdHCVZfw
         S7D5ekhoIW7ThHQ3v2tzS9rseEgxZYcalrZTCKigGfHfPLo1JkAFMEJ3W5TGW78M5BOk
         jwMPm86zcSf1saYyey7xHL4TyLAQe19zJ+LNw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797227174; x=1797831974;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zPVTFOVsI0MxDWbqekrMe6LbQOOwtw0OB3BfTIvEGcE=;
        b=FlD1POSU+pgQOJbtw4mSODHRo6Vh7q6hLmseK+iqL4gBeEsG6eIFJn2g+SczY/XetY
         78gUJ2nORKuF7wjMGeqtkkWXHK0eFoomgZDyxucmp3NR1grshO7nWhT3bjzZ2ewDQXI3
         JYFgs8VHRkGqOoEqHrU+NsKGxMnmOMJhXy96wc8iBoGVHAo1Iw/CpbNzWqbeyL36+yMa
         0Gr3BbxIHSuNMlK6fj1zBnuER5zxTL76lebM2xY43qwUeS5Ud5JFKDfu8nuMyh1C935U
         5NnxZwv9CdElFa+kxns9sqnXJln8Eu/yBio2t19oSmq2wiW0SsitW8yskhXW8hZ8KaTW
         1oMQ==
X-Forwarded-Encrypted: i=1; AL+hErEzVfFuQYPFmTWDjDWcjlvskIbI2z7IaQSYtkTcT2TP7UgjNUsUVRPWPwPDJhtybd9njERpPiNHLA==@kvack.org
X-Gm-Message-State: AB4q+uH3Jon4EE7MFeE35IHycKMr1kERk6NII29LqwxbQ79IAnp+5U8O
	/+8cv54sVkWeaEl1UuZuIH9RN4RnniPS3Itz4B2faNc+rqtUeusfR5zb7u3qDED5zA==
X-Gm-Gg: AZFdTZdU3n/km31FFrmHzSoIthDqxR4kX4olcd5/AgzcPNIGJsf6rL+YZrkvTr4eY+l
	t+MyTUu8WK8UH3O06wgkw5MrnqcBD5LBQMZ1V8iXBIQfbvFkNjc8DP5qxWgON29OdagCsyz27BR
	QiBOPL5Kn/pR/pceBOHmBcC1HCh6n8GUNf3JQ6QqatBCJjdkcp0Jfo/s599MHALFbd2ZLyVPmDh
	dDdztTcH7KAY3dijM/7FXxg986i+Cppt8dvk7bJ5ATu4P5tR6dMHZTKnxw3tLhoSodp4flxkzQQ
	sIiXa5o4qsETAQ6qOzYTjh5f3LKud035Qbie1G+fochsfLfNyXlX+1cLaPXrjrIdapK8nOX5WbH
	/TUAMfrmbudkLNshyya8VpT9U97Cg0fCuXPDN7L4qRnM7JQ7prXWgI3IBvUiti8a0ws5X5u8WKy
	HteMOkHG6pz0RxTFNbDnnAy9jl3iABp3wRRoSUpFVe7Jx/kiHgEyTZL9PIk7jQMHjbGZvvQt3C3
	N/J4NsDpk+TJG3TK8Avp8Rc8IAB0aOejQu474jDFUZN5gXnMq9SzdXXLuxjqk4bSm74uVTCiExO
	kY0ruDfhlg+Bbt5EPJTeE5h4AF6LJbY6twd9lyE4b5pku6HzhljwopjIayTxUwlzcABOtw==
X-Received: by 2002:a05:7301:4e8a:b0:386:1901:d994 with SMTP id 5a478bee46e88-389f4beefa5mr8725612eec.5.1797227173627;
        Sun, 13 Dec 2026 21:46:13 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:5d55:2fd6:29f8:aa30])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aad68sm22840317eec.12.2026.12.13.21.46.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 21:46:13 -0800 (PST)
Date: Mon, 14 Dec 2026 14:46:09 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Minchan Kim <minchan@kernel.org>, linux-mm@kvack.org, David Hildenbrand <david@kernel.org>, 
	Huacai Chen <chenhuacai@kernel.org>
Subject: Re: [PATCH] mm/zsmalloc: pin the module once its movable_ops are
 registered
Message-ID: <ax-B7nE_S8Ry-Jm1@google.com>
References: <43b2b2de2be74de98e7759cc2ab0ed8a.1@linux-foundation.org>
 <ax98Bvw1etDItVC6@google.com>
 <20261213214113.638054148347d35719fca690@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213214113.638054148347d35719fca690@linux-foundation.org>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: x5d7w5pzupaxf5tibmfxwm4kmt19pzts
X-Rspamd-Queue-Id: D058B16000A
X-HE-Tag: 1797227174-798206
X-HE-Meta: U2FsdGVkX1/jbYhAsTFzVB5/9pyb1hvZu8UHQQj4jwMLPB6BtYAtL6XGSo3V9GLH4Fmc+o1prg6//9xeBId0zU4zKbvXzcuL5rl4eyCjzgColjqlcx6znLQEg8mdQhm2GTa3Q4TLkg0fneQE4y64mvhfSnS6L1d5Pdoo9hHb+cH1iu6E0KgPNt5c74Tuq4XYq5A3WVWdTLXS/t0sUElN9EWfe9hiOJm6fwCjBp5GDykEXQNhPjzbFnToWL2jVvurfgKmkBg9+I2QwHXCtV4dCJwsD84tMNbgMBzVQ41IHWpe6OxUhWtebQ9JrET2vLLGqd6puAnE22I4UnMeRvL35wbFzk0FlPVYuADWzzus/tUlb/j/WSUoxYIVHRtLP89kphXi2+QBvQYoVbSbM+vheHBmSYcww/MVbdhFZzZRfmFYiQZj1Ve0iTePLM9CH6yQhIU1AQEyPGuAYcZ2bL82HROEgjy5BVa5nd33g7UUufaWgJHqXgc8QQevLgwZwIKWuaPPHis5xF5At8zsBoQsgOy6QVpLoZBet2O7Q1c/60MkLGNfFkSFvpbxkDmbFz+RzBMaV6KCKu6TLIJuKPogYQb3M9yQWvmCMfUhRqteDIhrK30FzCqoVYpmC+k6ZZoS3J59BnNn3ZUKkqMMbVu5REp3J3nDTS3c78qdOJYoeMb69xZ5ECx5fZLC42+7AJIjtJiL8sUqlp45pulAQvWKTd4xJcm3TJRa/iVLboigjh7BMZj8InXahuSFsU4ec6hZEMrH16XgX8wbPoNGneLnH3TSoqsCX6HhWEx6sJtQlyUO/gcRbEfiNKxcErJqa9FqBO3b2bKHDcrPMDpvmQkTbtcugpEA5l7uFVcauM71hNohRBTjpwBMhcqyhSZsZlOFIXBlByDjKVMFky/bMY7As0GkwmSQ66UTrt+qgnP1KQvE6e31UQOBnFjD2UzTMrht/IItafgEDrEAqd4L8H4
 wJtv1M4k
 e4v/rlXuSj/XGgRtn4IIovo3hd9YZ/exOrL7PmwN32uuyP4tbv9t2fmZUW+iuTGUtWV6ZHtNogchuQ7ScbPK+UX3L/KqLU4PnJFDF90Wy95/FP3XiVm67B76IghF6vbH3OyutiSKCJYRdAAKg9lFBoZ3FDGJmRcUTy/qQTP99mlrXCGMMX8naTp0y9zzgUIAJyucV6eggYf9QFKqNEMe7BvTeiMTdTVchDKpX9KDua/D7aY+andyFKVEIjyGmrJEzW8Ni9+/mtysbDoGhQIv8u21IAHFTuV3PEo/9XR+xwm4YYHSYvSM7pAbNtaaEALDxQr29zzvaV/XYyIH+iwXT7KyV8d8aMbTXu2Pv8ML9jPqeNaHiOyEhQoVsjRnSFXR5uT3d2dEYoB4OzNXQV4/UZXXqfDi8ygoa8FipSFflSZSTJWnDHMt3QxfBddGbSirq+tAIiqGFs/rSwzgJ/chsQNrM9uBBtqT4cIveTckoduq1kXOK2zQCB4YNyMalOURxTZYL7WVaENBT8GueCQw41EbowZXJdeRNOq4qtKKAVF0XBP4wLEF8iOIX5OrqXPN5KE8mx6c7P1FEvBBwkOty+AQ6+wpPUUvZ70HqPYa1qTKoI2c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/13 21:41), Andrew Morton wrote:
> On Mon, 14 Dec 2026 14:19:49 +0900 Sergey Senozhatsky <senozhatsky@chromium.org> wrote:
> 
> > On (26/12/13 21:07), Andrew Morton wrote:
> > > --- a/mm/zsmalloc.c~mm-zsmalloc-pin-the-module-once-its-movable_ops-are-registered
> > > +++ a/mm/zsmalloc.c
> > > @@ -2376,6 +2376,8 @@ static int __init zs_init(void)
> > >  		zs_destroy_caches();
> > >  		return rc;
> > >  	}
> > > +	/* A page isolated for compaction can outlive this module's ops */
> > > +	__module_get(THIS_MODULE);
> > >  #endif
> > >  	zs_stat_init();
> > >  	return 0;
> > > _
> > 
> > Should this be paired with a module_put() in zs_exit()?
> 
> As changelog said, this leaves the module un-unloadable.  Unless one
> uses `rmmod -f' with CONFIG_MODULE_FORCE_UNLOAD=y.

Right, sorry, I wasn't aware of set_movable_ops() internals.

> It's a quick-n-dirty workaround for an improbable oops, pending
> something better.  A proper fix could involve taking a ref on the
> module while a page is isolated in isolate_movable_ops_page(), and drop
> it in putback_movable_ops_page() and migrate_movable_ops_page().  That
> needs an owner field in struct movable_operations and is a lot more
> code.  Or maybe there are better ideas.

Maybe also __rcu zsmalloc_movable_ops, but adding ref get/put to every
isolate/migrate call is probably too much.  zsmalloc tradeoff looks
acceptable to me.

