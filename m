Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 60203606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 14:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TvMFwTH0
Received: by kanga.kvack.org (Postfix)
	id 1FB4B6B05BB; Fri, 11 Dec 2026 09:25:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1AC776B05BC; Fri, 11 Dec 2026 09:25:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0C3676B05BD; Fri, 11 Dec 2026 09:25:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 983426B05BB
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:25:58 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 32A78160A3A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:25:58 +0000 (UTC)
X-FDA: 85531926396.10.6CCFCA4
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	by imf09.hostedemail.com (Postfix) with ESMTP id 5A225140005
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:25:56 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=TvMFwTH0;
	spf=pass (imf09.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.44 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796999156;
	b=GQtoHAJ56RgfYX+U2JFgh16iS20dafuGhriU1pyLIK/ZwSdJQtozODE3KJ2gs9Le2V+Ax5
	P7Xq0SwkqxcwBkp6+bFC4DEhrwcuyAIKNB4bvslo1U8hQ5zIjZGkbelxaqEpXc8ML/KMid
	xPWwGR7S0AgqI1Vqzr4AZJ6ocm/cQUY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796999156;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2ldiDKMzANgvfLwi1RqE+yRCdqL8LTDvHil7ZCBz/M4=;
	b=xEX6VZvO1TTYo2vZeb/Rbx5mFAczLE79ezAvUw8aD/+m1Ux0ybLsS+jXAiu7SFEeqJsMAb
	tQGxClzOxo79W4IX9ZkOzykfp5EIC2Z1xi+QESuEGHyXxKH5oL2PGL4tS4poUnlz/hcKAr
	njCIQl2h2qOERn/WPea9mI3pV9zkt34=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=TvMFwTH0;
	spf=pass (imf09.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.44 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-716b58a4365so592169eaf.3
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:25:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796999155; x=1797603955; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2ldiDKMzANgvfLwi1RqE+yRCdqL8LTDvHil7ZCBz/M4=;
        b=TvMFwTH0pcSRuAtiDcfxL/PEVPTJsLImMfkpzPBCySD5CAY29hLkGBusG5kLzoHv9t
         tllIYHOdHx5URHwiYU2KRZKu8kvHqCIDsagdJBToZzi+/OHi/18lnhM4UWAcZuSbxr1b
         uOvavHsS0DDQe/dtE7CtDLHye4lEYwoKIDrAZnD1hvVYBEFn/p8D74y8hBVkHhOGyHc7
         YrJSQLZ7sDsgLntcDal94iDq5kvsew5G8itktUM6HY2ric6JEc3dLGx688CSXNbPTd/r
         qVuzXRf3wWODDVIwXhEAC3L5E00vD4G7xVvdgZeq/xFfU0cD3TYs+j4mZOzRL0ilm2nE
         PmgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999155; x=1797603955;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2ldiDKMzANgvfLwi1RqE+yRCdqL8LTDvHil7ZCBz/M4=;
        b=kjG0c5ZHUDJ1vNx2SPeLpodA2Hp84C7M/YERWSIjU6XEXubJxlEQCCrF5Q1LjgQH6+
         oK1E1SX2BJ8ER5jC7+GMYeIdjZxidckDx6UrwwxXHsqmy1zCp78o8YLeaQcJT226UA6O
         oMyvinf3HKrduQLQO4BciF15OvOpdGwhU4NJnbAQK0GfH5knSqs/cBORpUag8O8LNNUB
         whOnuAlmkB244C0W2pMJBLN4/1STVTvuhoQkYA+0/rX3sIKnKN+1Uw9BZUiNNB85Uk59
         dVITIk4y9tvLL6SIXvgjSadC5zllvE23UQjtn90lxmaLkojfXYCN8o3zP+zyHE7PJ/+K
         tGbw==
X-Forwarded-Encrypted: i=1; AL+hErHpH/xbhxr4AzrL+zfbrzYKST9iZ/Es3N72SPVOQ8gGLDEFxKLcI+vaiWivX8qRoq4QpBbh2W3NxA==@kvack.org
X-Gm-Message-State: APuU4Z/1T3COp6v4/ZkK0Msn/kMUBi3kWBWrZL2sNKV4nVL252bnxvDp
	P5rntS28PCRbksP4LDCOa+2cnDpW74ufHtH4y5xcsU2Gn96nVlyjL/ki
X-Gm-Gg: AZFdTZei+CqTtchT7kxb9/q6JQv9jRHQ9nqFhO7FAjO+M2ssw1US6ypB3ne99X3uh3R
	BKi+PWA5VWrqOKObaxrUcrnwog0tcbmYb/6pIknlH4z/Tvt19URtQrQQjK0Px3Se9vKA3Dktx5q
	OG8YtNoKz8OuJfWLKa/3Na2SulZrosvzl+jtsV47NRBPCKcuHWkVRcEtjXcEC5cCh4Td0IwnWn5
	qZ+lOSsud2WvMtNa+Z9FyJaxHWea8qsNfy/GMEFwesDPxn4OgQT1qYmI4Eo9A24cHP945wBLpYs
	97YDcgLNzIJou303bJxCIzHQ9aoFTPEJtd21JEYfUprhdUshm/ObRzpj9Q4W/PLnU53kv81HcQz
	AJq6pU8Jrcf4V/+n+TJvAeuRMLWqMmbSecNt1DBRDHTwzor99BwOsn6yQI0JcG3hZwDq9Zpzjqw
	z+0TXk4e7CAtW5Ya8Jy1c7G+UCncpL6MtOEjXTX6lF8cjtc+LHAy8MEXERKC7t/urtdaeM5Eyxf
	hseNNNkFZTw365idLEv379ItLECwOBoRy+JWMYz9ZnQMU/aBjqGtHyYobBnHlIvKcvR2/tuOpqh
	mVhLSvJxgJ84ZJJ8MAZlx9ZfGfKkE0HUbdOcrdLFPfazuz3y2qpCzg+z//O4
X-Received: by 2002:a05:6820:4d0b:b0:71b:1653:93cf with SMTP id 006d021491bc7-71c4cf503dbmr1928288eaf.51.1796999155256;
        Fri, 11 Dec 2026 06:25:55 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:71::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c507e74bcsm1981482eaf.14.2026.12.11.06.25.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:25:54 -0800 (PST)
Date: Fri, 11 Dec 2026 06:25:54 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Chris Down <chris@chrisdown.name>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Michal Hocko <mhocko@kernel.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Harry Yoo <harry@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Maarten Lankhorst <dev@lankhorst.se>, Maxime Ripard <mripard@kernel.org>, 
	Natalie Vock <nat@pixelcluster.dev>, Tejun Heo <tj@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
	Balbir Singh <balbirs@nvidia.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v9 RESEND 7/7] mm/memcontrol: restrict memory stock to
 leaf cgroups on v2
Message-ID: <20261211142527.3155944-20-joshua.hahnjy@gmail.com>
References: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
 <20261207141943.3506310-8-joshua.hahnjy@gmail.com>
 <axuIm4UC2XZLBcc0@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axuIm4UC2XZLBcc0@chrisdown.name>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 5A225140005
X-Stat-Signature: fdri6wq4mhbt4n5j1wzf6fjdoerkneps
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796999156-862458
X-HE-Meta: U2FsdGVkX19cAYwQxhxNrx5Wsccb7MoaFquNO1eyV093feTQZf026pfnOHRmnwBaZbO78/m5MVC577JZGLkMsFgaQv5UcrKby/tqwsBHrPnsEgtD6Lcgqyd132vlZ29KqoN1JcgWZtVvhA9FJpmZ1z3Fei2sxlJwm59bzMPfeLqE5xe32TIQ9cDHoakXjxKahR8t9Ae+1aZYhCXN7mTftxtaqQ5wstAyrt8m1TkaA05DQE/Vd3RIw/t20m2GV7XwnO8OVgEzbhRZgfUjXSsHRUHDonfDEjxV+zPEfsQs+KNnwikTX5y+zoSEnXmpvMLvMKLmZksRdxwk/790Q4V07GmodyeXrAmJZmHS5FHH+clQv6kpZYh1P9lQT/2vqN90SGQo869BfC1oMZeqdbKwZWCmJjJ2Ec8R7vO0Ka+dD/YCd7VBBz0bC3l7ig8D2bNC3qeXpbpiVCtHGv/JqWKBRc9wgaAR1/LKfkgXkJpicf8zzO1u8NyEPhURxfPMOSFRuXWb0xBA1bpNUcGhI2bfHJcmREiRCplQoWiOCe/ocRqLvzbmyIb182bAxtt0rJVvG6j7WVIjNIBzYcgWV1tYknc5MPhRGKgn4wkJGEFqFi+JfXcpSG3x6Ge4mxJLPH6VDQ1rfI6qK+vAUITJaKsVMTJvhGGvTXC61LJRs/+Il4Mu5hITfnW302UKrq92Hqm/N/X5oBDYv2kWNRoIiAAIQd6p2W0EpU8bRdXEwio47igLsyWX5iZDlDcKBFO8cXJ2b10txk/0uTHVzJRhOVCmlximlNuYnlTGGlmgs+ByzDhvhLLbmi+r4wtYboUEuaGYcgVi3J2LL0JPj1EVvyM+loAKJdj2L7uNJ8eEKP9HOfMeXStPNx2b3t6LA1epLzqvgEnTn/YDU8wUUNN4lHxIHCNVPh3yXqexUcQ16LcCqVQgRgfIhprtDkzxqc+/hp3Rp3XwsxFIwIZ2dSv+CnK
 9nyJ2hqr
 SoV1QWOxqmzKSdtxt9KLzXeq9Y4KxCPtvd5Inyj2FAYMyOeZjHRkRbVx7yp+iQQawk0OCiRa7ItTCkKh/6m/bV0YAk+rmdY22cmSE8fX8v7QsD+xSJH1Io2z3wYIDgel9WuHCgzEJH14rx1WQkMK6EI5SJtg5NqZzqWT78cTy6RJmjvFcmUiXQoWslCj8TFFEf1IkrnHKnySzBeALN/uWZx9GpOvqU6SRSZ2fZmLv3v988jxA2vefSWXb+R8Gi7rcVZPIm5weSrC0Qx3d0kJoGz8SXvuGqUZUQkUpkNhXIQAW6XE4st9bXIrNcQNS3d6V7NR0+3xEGFWB1eljq262f3hqxMUVoQF3bCCv1oswWqNQJopY+STOereKwogHaU1vRVGLXKIkszr22L0PUrPFqAivbtD3gBlw6f3brQ7WkHfXemdJVbmNK60deTuKq8RKPZX8kCqIZ/TRL1+IiGVm4xtVbvuA82XlfzxuvFTMpD6265WNLHTL6tnYPhZ7nnKrnCdMzCJI+5fNtbfbFbrCTuOYDxS5TAUhsodFw3dO5ig4Lb0oqAmxrC3oJ4toqIBn3HMONQLkO8TwmtibF+TFgk6+KiXSBNy/ijNH/ocm/mrlNhEfG8HItEMJ36S+KCD2yZBt75WysaPfl+jg2/g9ROE3K/SpapCxTNOAPqGwPu9KnJ0afiClQYys5wcofzNQquKR9HN6vd8gdW17hwJNl4NiFEfd0H0J7Wq/MqJpCIauh74lIu6TGuNfPFFdKMZVYEEYhc+7Mc+De1N3rSpdS8RQww==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 12:22:35AM -0500, Chris Down wrote:
> Hi Joshua,
> 
> Thanks, this looks cracking. I tested the semantics under KASAN and lockdep
> and all looks good.
> 
> As such feel free to add:
> 
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>

Wow, thanks a lot for testing the code. I really appreciate that!
I hope you have a great day Chris!!!
Joshua

> Thanks!
> 
> Chris

