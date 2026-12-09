Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 42801606A336
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 11:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e50/uFv1
Received: by kanga.kvack.org (Postfix)
	id 5B6FC6B05C0; Wed,  9 Dec 2026 06:37:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 58E366B05C1; Wed,  9 Dec 2026 06:37:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4A4F46B05C2; Wed,  9 Dec 2026 06:37:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 27ED46B05C0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:37:34 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B07B514036D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:37:33 +0000 (UTC)
X-FDA: 85524244386.07.45A20C6
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	by imf08.hostedemail.com (Postfix) with ESMTP id E24E2160013
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:37:31 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="e50/uFv1";
	spf=pass (imf08.hostedemail.com: domain of pdaejun@gmail.com designates 209.85.210.181 as permitted sender) smtp.mailfrom=pdaejun@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796816252;
	b=R4/AY00ERa3+olvCpUey+aU+ClE7sS1XF1xYZY8zmaoxXhApTdh2NFsINT4707qpYtWh66
	vUxSa7W++asyV//w008GkM5/7EawXHm0vwhFPNKKh02c1ZjSgd2TjqiwnKiliFdeXErW7C
	O9mZzrHLAkRW3vwqcPD6M+mKNdE2U+o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796816252;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=53TUK4zzVXxYIchIyUxVH/xedkguw/YNZquJ0FlfuPA=;
	b=fZVGNOjLDpdufcxocYLpMuYUJ3dLeLoK99sKNG5FvhH+nnAgE1u2+Cr44q6873BXzNKpMt
	E62/YZJC3SD7U2w/TGayJV18bcni5bKkpr7fA7JKC39AS2CTSyHlfPc69P7HeprgEA9Ah4
	GpwqSDgkqHEo31Qp5mNtj4ms5kSicps=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="e50/uFv1";
	spf=pass (imf08.hostedemail.com: domain of pdaejun@gmail.com designates 209.85.210.181 as permitted sender) smtp.mailfrom=pdaejun@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so607331b3a.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 03:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796816251; x=1797421051; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=53TUK4zzVXxYIchIyUxVH/xedkguw/YNZquJ0FlfuPA=;
        b=e50/uFv1FsEWaLSFtFcHQP5uQJWDqvEXyTtp+vLstJ3NVKzJXaYoAw06AS1u1DLRpD
         WqdMAT7dWrTf4kV7K2Xa/GycSIXPLxbZJzSSS+N0Hl73OchF9cnxq+QQlRb/3+V1j3uL
         npML57A2Z6mJw3fHWfX9h/fOYiMFWMAvrVLy+a9+0MyB2XDf8cQjtNLyrlKvmo97GIgh
         8OLCgtprpe9uiRjeLf4Np4blYMacxPvJU8Sf5xQeFjOnfeqLnHlWFv9vDBW8DkLDul4x
         GvlZmlXqOiCqRppXnneHmC+EiWY2KmrtufT4zk5K+QhGKV++w24TO5iKCLKUiYEDhx1y
         5Nog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816251; x=1797421051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=53TUK4zzVXxYIchIyUxVH/xedkguw/YNZquJ0FlfuPA=;
        b=eXfqFo3o21sLhJquvtDnOrzputFuoadb2aOpLANyhBCszGUpeBymjdPkVDJSJQ6p9f
         F7Q3TI3TApZp4dkoCrvlH0uQi2KEGDzUrsAH0cZuoqntxLQmc1haAVpO/IE8jVtlJhAh
         oHSruNo6Lif11URYeL6YskxpW0wL5X/ZuPeRymQh4kE/K9ZDm8BbRklsJGdHaVgMJ8a4
         WmMAZyY9TWm469xrWrdKCb4zK1q1RLmIoNa+/1fhm2al9bdGeOR9PiEzhbwQwKrac+EU
         3dqDbcwyPBsyhFYJ5TOMjP8OvQUYPNWd8aYZJ9GUok6ZMwtCf5fo4UsqJvWr73jEsfsx
         bq9g==
X-Forwarded-Encrypted: i=1; AL+hErHrh50s12OyXMeGPO8XFFvrhoX9OdmIThbsGp5GDmoPq2B1XAwr094mA/6vs6UJb4bXrzCKP1KVPw==@kvack.org
X-Gm-Message-State: AB4q+uEKf38KiZwhile6tU6fBtq6uj3E2mrmlYxXRuWJSHqKMu/ea6rG
	/Xxs5ksGfRXPBMg1k8R8n0OUySYf/Kvbnq+q2uaDRCtc7dCHigYZ5eYV
X-Gm-Gg: AZFdTZccRbyt4UmPxDxenYFr4RwiiARzIVFyjuPKLUwqyY0zj/3A7m4cgttnBR3h0Hf
	qPaDNqSnxHXIkKxe9vfzwIVhcm+jqDL7ZldNspvCYyX+f3s3+idLXF6vzVC4oGU5F+GN/YxOU+L
	iZdsMFhbQ4CCHwM+dQH03hZC0pRhEez8FTLml4Dl9zIBVgeT+MwslK36m54tcqckEhZXJpLDNuD
	QFnBSu+ex4pmDRUaMdphpRoARX6U+YNUWi9e867rdI9QoaXOZ1CtHYSlwQ9iwvzcRItdUwzZPXW
	gYdVBMM5kl/574lflIWY1YNLNEhhyG+Kg395cobIl/vjz4iqo/3LhNGF1khKZ8JhhY1pvMzo8T+
	feVAZkYU9LOW3mdY2reGiALkFRosnd8lF/Lkf7WzWbpG4vfa3Lwxb4z50MgL2wh10NwTJTF6hl8
	5L81LUUVp1oOr4u6fdYQILzERDq2MO3b/iAGDuq5E4+s6uOoKEzX25/0gWXacEWdzcXgbdCiU4u
	NQwJSkt3h4uJsEZJmuFQJ4lIWbaA8ODPhAzuecW/WH4E2VxIWaH1fJ2aP1KlLXNtloO0XQDhXwN
	f3mlJr662xlYcoZbCS8CvfPgtoQCoahbOjh7WxMsraEA/gL7gjs2ErocYxkDDg4irKWMPd8KJxO
	LYFU3Pg==
X-Received: by 2002:a05:6a00:2e23:b0:8e2:80ca:5333 with SMTP id d2e1a72fcca58-8e4fb9a4f62mr3030419b3a.31.1796816250672;
        Wed, 09 Dec 2026 03:37:30 -0800 (PST)
Received: from DaejunLaptop.vivo.xyz ([98.98.232.245])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb9a5391sm1551862b3a.29.2026.12.09.03.37.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:37:30 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: daejun7.park@samsung.com,
	Andrew Morton <akpm@linux-foundation.org>,
	Matthew Wilcox <willy@infradead.org>,
	Zi Yan <ziy@nvidia.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Harry Yoo <harry@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Barry Song <baohua@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v3] mm: fix /proc/kpagecgroup oops during large folio allocation
Date: Wed,  9 Dec 2026 20:37:16 +0900
Message-ID: <20261209113716.8-1-pdaejun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <1d6f8913-7f64-4f42-9d44-53089164d259@kernel.org>
References: <20261209-kpagecgroup-alloc-v3-1-980183a117c8@samsung.com> <1d6f8913-7f64-4f42-9d44-53089164d259@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: E24E2160013
X-Rspam-User:
X-Stat-Signature: 3ustswm1qqiz8t5k5kq9ytyqmm63yyir
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796816251-948668
X-HE-Meta: U2FsdGVkX1+dRegIHKU5qa9PZ7hNHGIGbJL96SEgmydsBe0A7Z9+4HRS7heKgXsEfbJ7bhCNn2deg3SQKAYO5kJyVdzeh3AgOEWYB44ByNrsvFmX7TjOootBMB8PjRH03oQKQQVAe7qSC0i1zMkuI1TeTo5WROdPd2nfp7bIlTYYd6g37kgJyOdOYpoomLbwrR1VrNoybRD4B8kMJ3TMBQuEVNVkwVb+qanBldJ63qBw/wQXrB/wV4s6yKh9lQycfPQuCt9xsj4l8jMV6k7JiSQSAFZCXg2xjrMPVdOSL03OK+EezUTG42SGWEfJL3tjlEmXByuJD9LdQDY03+33TK+b3UQ5oPC6+EoQ1bJ4Iu3jRZayBSeJAtObA1VGA5f/wJ3MqU8T3UALBTs+XGOsPE7SpIFWoSso04AAi8+4GLRA6M3iiYbx7+L1/eZb8/dXwZ5csBnuBVnjoyUO9J02c4T1xTFjT2VA2XS+MWn00FmXh5NpEPXJ1ToJWCDI/Lxw5uJ640vOgzAgcswmNj0p/041dGjxEDbflOOojINiVqKu892PDjHEs2vrDUbQSj5+4/Dg+A++wytsDgpgwYFJY1Z/55ae6B1pYeHCArhlEI8Z5+4se5Fk9e3T7E6TIfoHA+SJ8EHouj3WliGbBGVacZ87+QHWXNaB1/CUPuVdxmfIZ/MjbAFQbD8ylCNqWbP/2yvmHdG6HoXUsZRci3PuP+omb5twTBIUXaK5OzW5ysIaLuMiNjxqSkuNmnw8IVLdKA58J+3H5ug+BM7w+nFEIZIGEK+jYzEZ8dKj6aP787vcRfVUpggG4NDjFYQ0dreN5+bdKqOvu6AGyLZESQb0PnfmoGOQzOCQYZ1zXYwERhR4spUXVMemk6rJ6CL0kIR6UmQ+HJ7u/d8aMVo26Dd0a4O+Aew1OtKEQLRA4jXq6rv9qB3nZxxlsKAw3h475fIEljjvZz3qmOUVo4QLLt6
 Zmw2WECL
 dE31MTCzJx3dkFED+RlG+eLtTyujgBJD5Jvx4ka+c1SRTRIqA5Ai/RvfJYKGar1r1lsugi611byRIMuYTtVBqh4UkhcZJEdoMX62YOC5BDFz8Ckrz5OQbD7svYIXbjiw1d7fCVmXAw10jGgDLipS2vnNCuBvvO9AM8NP/TLPD+npzeBrW2JFGqe93NXa7+MJ4j6Jr/VlHJ48KHfILAX5N+TUkNpxsdZbmJwOiyG4aJq8xx3mrw1j1kqYHk8kwJ3HjBajfj5Nc9FcoIIcK1DH0iiRPRDHE3jiHSTHbjz1XPuzP2kJRA4chkm/YxpJIg9f9RPEsNdNnAV5+jgFoDTnI2VU6U7WSNjQlHgGJWinObsClTwJtKo7ZwQ0qrNbrmj69Ugp6zHMbdBiEp9P7dZ5tKd9Yf2RL46xBuRI5e5Jw82tguT7EF5JX8wS/c5/SygOPGbJZTkczf/YlSQxepFWmHlTcBseEzus5jWFpsFfQPgduHDSicZM8PcNGoL0w8D7AF0V+EssdS5UIrHdiPrkTc6nxouT6tDy+Kba1ZkSn7BkUgJ9Ksl3YSPpclwQoWulM4TH2MW+T7eywmCBAjOOTz9iiHyuEQ8abF4WCVScbzMTKjQQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 10:29:16AM +0100, David Hildenbrand (Arm) wrote:
> On 12/9/26 03:08, Daejun Park via B4 Relay wrote:
[...]
> > A PageTail() recheck after the load misses a page that becomes a tail
> > and stops being one in between. Instead, decode the loaded value in both
> > readers with memcg_data_lockless_objcg(). It returns NULL for every
> > value _nr_pages can take. On 64-bit big endian it also returns NULL for
> > an objcg at a power of two up to MAX_FOLIO_NR_PAGES << 32. Non-kmem
> > folios charged to that objcg then read as uncharged.
>
> Why not simply trylock the folio and avoid all that?

Thanks. A trylock alone cannot close this race. The race is a free
page being allocated as part of a new large folio, and without a
reference a trylock does not stop that allocation. It would also set
PG_locked on a free page, a flag the allocator expects to be clear.

With a reference taken first, as Lance points out, folio_try_get()
fails on charged large kmalloc pages. They stay frozen at refcount
zero, so /proc/kpagecgroup would report them as uncharged. v3 checks
the loaded value instead, which needs no reference.

Best regards,
Daejun

