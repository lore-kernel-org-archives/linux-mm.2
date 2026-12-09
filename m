Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 24E26606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 01:10:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=pGyk9OEL
Received: by kanga.kvack.org (Postfix)
	id 696786B05BB; Tue,  8 Dec 2026 20:10:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 647276B05BC; Tue,  8 Dec 2026 20:10:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 50F086B05BD; Tue,  8 Dec 2026 20:10:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2AA636B05BB
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:10:16 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B46E4A79B5
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:10:15 +0000 (UTC)
X-FDA: 85522663590.29.3CA21A8
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	by imf12.hostedemail.com (Postfix) with ESMTP id D2C3C40010
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:10:13 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=pGyk9OEL;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf12.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.180 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796778613;
	b=YcRdrC0UH75MAvECcwz8CGuAtYKkJ7bcyjl4LWJL2CVfMAGUL+6ujaYZx11HTFE0TAGv5C
	chdmkxR1xmyGUc2HU4t8t7TjoYD74WKP1teSxENvzlX0lrqBrT06GZ8n6IHNSo0Xkpbb9D
	gxxBguaiGtg6OEig9IavLPiyrYGsT8s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796778613;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nTkGSOKDyYTxp9jqlw2Bw+A0AsyEykVIk3W0aHk2b0I=;
	b=6Nf/Wy961iJBPgR71TPIZHzvSVfWXKQ0zkTd4VLG+QJsS/HRFsDOxm7QrSPakmVq38sp3P
	ZE6avk2eUer4htiUo9h1PQZQLRP6Bvo3ByKweZJ6gDK8TuNQc4/vN0VDTpvkc2cE9hUBRZ
	e+ApD8Q8FEMS2VHTIJN09y4zS4y6Rw4=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=pGyk9OEL;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf12.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.180 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b335eeb340so4236197b3.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 17:10:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796778613; x=1797383413; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nTkGSOKDyYTxp9jqlw2Bw+A0AsyEykVIk3W0aHk2b0I=;
        b=pGyk9OELa3bZprHy/nBtxGh2TfftRagThXUtFNDubQwBholAEBQPc+F+D0iN709K9q
         678WdQF0cRXm6K6op+A0mb5zrbE/KD1L3fQJxU5Ih8n051FaI8xXa2uwzBkfWaP8PeAv
         sPAnCCNvA98XGjF9dK32H/ngfofYmonNGvebM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778613; x=1797383413;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nTkGSOKDyYTxp9jqlw2Bw+A0AsyEykVIk3W0aHk2b0I=;
        b=GBRFhvRL/x10nvyu6h6w/NXTbX0Z51buFze8RbPAcZ8MZ8/q18AqlXeEnJHB8QZUP5
         6KUuygxTqedrrIgOtf5994MWjq0DyzEwyVJl83re0SAR7UPsCE08/psit4mFAAUCunfa
         tKiNRC4dul8zH1Ywu8C0loGk7AjcYoQui0KggVgflYvsls8JCfafYlR1UWKCQbN5N5OI
         MHvZ9StanawX/NOpPXLwqHSwN9E9oERedrEm7QNJSGnj0CQpYKTGDmsiuL/0zJIbOnfN
         OdxeACWRTIpZc01hAGQ4IRMjpM/+xGKMshwlPGZKzWgKfS2F/rdLG87TizBESmKhzdwc
         LkNw==
X-Forwarded-Encrypted: i=1; AL+hErEQg0/A2imPdDiQilOHQsxHDwAMEHv4SJLx2U0zT9t7kYmI5COgga8TrGH1ZIiMu5q2ns6DpCGUIw==@kvack.org
X-Gm-Message-State: AB4q+uE+kwNm91KqQwGQtXHS9Z8OfIN968IfK4CsLcVdalxrOW1Sgto/
	qzdt8tClLaM/s8JRmb5dxMPCw8CdcpvJNaD6+aO23d3miQt1EWMy/hpR4GwxHo2Klts=
X-Gm-Gg: AZFdTZd8QupezWT3yWAj1q/OBvMML+lypjifZGiyvCYClSiLdhLkRPwg7P/ZlFm/vin
	Oe6bi6RyPeI3nd1+2cGltARaHXEmom0j/REA4T9YnabwSuHVkRU50Trr1Xej/9BV+qkVNwSn9n7
	/mmCb7ef9jNeU1juu237ijXmw1eAEZ9IkeG0iOhgLGAe7Cf2z8cNid2RAIkdLVEbw57QkbE10z3
	EqPNX1tBYININY7cIN0NBzIk/+TfPvcRCl0/dka8Q0xaEYIakiptWecaZgg1M+pN1R198JlJ+Km
	uHaO/h/ogJ+C2yh/h6EVkiamV7tLaSE0f8RvTHYAJHg++SjasegdtvAtemHUQ/PHmUt3oeupUxJ
	a3o3sxuOakOTcvxYoSA+oybjn7cKdx/L92kAr0/goM3umDWT6lZYXHcOb4/xUNW59FvjWQNs/gd
	QDNq/Vju3rL5Hjg+rA4nYp5lcXhBuuR/ILqxI7S17v2Xoz28Y+MUjPiexpVBDYUZM5EAKute0w3
	TiLDCp5X6b0xfqhCyHg6jLtgqY/uGcCNLYPPZlUXFHWgh4gS6zx2y/G/IVyzJ76ASeh15zkVe1z
	GJdlv9orT5x8VkF7vk+cypW+svH7/ofRjCYpgQbMWt/Eeiz9uCb+fIPzdU5cJy0ZIfYkdKX0Csg
	jMb0eBxysMX9pOBxzr9x55gfalEqagj8Vq7WhVOKBVKDkakYHiYeJ6gXpOBIJe371jygYyXivE4
	xp7MAKzy8kWvItT2aAV7B+YbJVAhQRXpMfLhPHZYn8WX4qQCYIPfjn4JuRXFJXCdP6nW4oxCOyO
	XsGaYpGB1Zm+iqsOv4=
X-Received: by 2002:a05:690c:e3c5:b0:8b4:c469:bfcc with SMTP id 00721157ae682-8b735b26885mr3593757b3.65.1796778612939;
        Tue, 08 Dec 2026 17:10:12 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366ea58asm3589177b3.37.2026.12.08.17.10.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:10:12 -0800 (PST)
Date: Tue, 08 Dec 2026 20:10:10 -0500
From: Chris Down <chris@chrisdown.name>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>, Tejun Heo <tj@kernel.org>,
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Muchun Song <muchun.song@linux.dev>, Harry Yoo <harry@kernel.org>,
 Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, Vlastimil Babka <vbabka@kernel.org>,
 kernel-team@meta.com
Subject: Re: [PATCH 2/4] memcg: uncharge kmem folios with
 __memcg_kmem_uncharge_page()
In-Reply-To: <20261208125840.3155944-5-joshua.hahnjy@gmail.com>
References: <cover.1796670031.git.chris@chrisdown.name>
 <0e52b84e08a4691c9512e09cc0cede1b06484731.1796670031.git.chris@chrisdown.name>
 <20261208125840.3155944-5-joshua.hahnjy@gmail.com>
Message-ID: <axiqcjNaRWZNe49Z@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: D2C3C40010
X-Stat-Signature: p3e8qsebbznke5tfjdspqyq6q6mjrwha
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796778613-254683
X-HE-Meta: U2FsdGVkX1/9k64xBasdW1/DmDgQiTsGkGokSip8Rrp+DW17NH/o10qzj9IRJsuQ6ltW1f7yW4b8olxw7NQGckJJrKRvsTZojdybt2wwTpUVY8g+ifODneGjVyXoz0zGgWeLPx8b5BOeMTBLjX7zAkW6gnNVVQ+madmufRdYRSJ9RhZ9epEtos5xQJEYJ0cwvbQsV9IDK9Gzg/5f3FSG9CkvFBObjkBd5EHZaMsi1tvIqtTjHKZrmYDfGGbNkgAZMIybkVv53gEYfkOhnmO+dF7cYlckEhFBL6yfJd6T+h9MVRRwpxq4Kv4KENTpO7GD/0wH9nxq/hkofuOvsmZAMYdMJJItS8vt2+1mvGZi12Cb5/gh+zCzm+RXS5jseRUYdadmn/CYOfvGfj8Fk6EsZvhmiXwhVpQuQbJzYCnSgzhiwmsiRE32jcCds8NaOZjPZM5sOOilaxgQvLcrYzQ6cKVTtLGdxIqxRg++NmiIRj9XNMxmA7TXIEnRMcAJhb2qC1Wa9werz+X4UtnJAfSW68yQAxU3GRWKIhYU22dLylgZy2WzFTaaGB3Rvjm0i4JbabU3936pxuqqhqQNAgRumQeYh2UhdBmSZYdlywZj2nuNAsPzMTlECNrnYAwOPjhH9rdRktbappYPAjfQIfYMAjUmxw4zNW22EqtGmsNBc50Z0CwCp3/bhKkjQ2Xxlsh7wfkZyEYI712rHJBb/LoNzsTT4Z3Uhil0jx+GJ2YqLVwZKCKqtRV+XC8zpXjQ+uFfoKvMIbyhpHtcKV780KaBLhKdBBCEeY4vYmVpmVbZglfXA4+ejDQdxz9IaXR9VayXKh7z2oroxJD4fsdWJBTiKOUjpoOIEhWdt6yU8sGXvU7aYmus9vWLusL0BvoGhsJmrz1Q3TUpRuH4GrCrdz4cDTcBd6voyrzo9kTG3dhwh/BDj59rOLE18EftbNaiCcR80nUVVuXdXVO6QnZeoKZ
 DATDaAy9
 lvBuaFzZ/5A/EKStmZoThgGVTxF06xKrsuIylOS7YUdZKGGCgw+RYkLhp9xS9BegPuQsdfOIYWgDjA7RoPgRATMCJBI4gUFJrccGd/s2YuMDzqHRmERhybd9DD8QTGBFzaGu9DRg7HYERRR7a6fiHDheZfXaGojqpey4zGTQ0qZg5qEeD7k7jLnmfo8lWko6Jf+uet8M6VphCtvSyuG7zi8rh5CkRZQYftjtMInEHPe9XNY4V9PotoBiUfXR5diAvvALd8fvyTwRscvy5uLEsL1eYiiugXG5WUzbXucTZLv4UoFoOPsZjYsyFFhDenzc+6Vy6KgdZilNm4N7SUwwNG/cEusasJQFpmCrV2hB22YVzEQpSCY8Cs+BWoGqs1aO1HWUdF8ofZUq97xyNC3/IFBl1ZnPWLxXNADPO6CeDNMe3/4i776myVfFkyXFmAxs7StC/z1sA46BNxVL7MEi/0cgGBZvLyJw52cHOOys9grBOUlZn0fvmbwUlWA16hS7IJ/Rj8mYIzBta8c/Xjs3E7PXEzXnahC8+trZV5K2FJOY/VSFQYdvkSw3HwARnZfKY2g4ixu7igcoWB2WkzFtEo6FrsxeNb2RYS34EUAH0UyoQmWO/QkBSxsQplzIC1TF5xZ4qNHovBmdUDDp/3fBJISESsH9ts23nHjLj9gTZ44LDb78XtYMX7/8Cv+b/3qzsa/I7DOhOMZUt+4MVQUMqbFQGmAo69TyIZYPvoW4Kn4+2UQjthxNSkI2TKEx4Kw3ZKSrAbO8rFUpwxot0jFuJt8oozm6bEUSzRoya+yKEhrkg35fhluhbue6pi3xyIKYS9OR2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Joshua,

Joshua Hahn writes:
>I also took a look at the history to see why we even had nr_kmem in the
>first place then. It seems like it comes from 5e8d35f849b1 ("mm:
>memcontrol: teach uncharge_list to deal with kmem pages"), and at that
>point page tables were batch-freed throgh release_pages() and could be
>batch uncharged.

Thanks for digging that up, and for the review!

>I left a comment on the Sashiko review, I think this is fine too.

Thanks, I agree with what you wrote there.

(For anyone following along, slab already behaves this way anyway. If I
free 100000 kmalloc-256 objects after removing the top-level cgroup they
were charged to, the root's counter keeps their pages, so there's nothing
new here.)

Thanks again for the review!

Chris

