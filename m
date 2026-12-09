Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2DAFB606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 01:10:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=JLXiybk6
Received: by kanga.kvack.org (Postfix)
	id AD9F96B05BC; Tue,  8 Dec 2026 20:10:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A66956B05BD; Tue,  8 Dec 2026 20:10:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 97CC46B05BE; Tue,  8 Dec 2026 20:10:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 72D136B05BC
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:10:19 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D89AE802A9
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:10:18 +0000 (UTC)
X-FDA: 85522663716.24.DE7C26E
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	by imf03.hostedemail.com (Postfix) with ESMTP id 079932000E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:10:16 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=JLXiybk6;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf03.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.52 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796778617;
	b=yyYKdMEMG3q7+NZElLc4YAscjiRNb5WgiaIcOvOy3QS0pFK3TYRSbU+E0wyqpxVr+Aczwa
	UO+mgrAXnjFcBycxcLSXCR0mlJmobr/ODLJVIGgjjNT8hwN4qWT4AqGiWRki31GYjgxios
	Hh0175KQUu4zh6XbqA56f8AFHaLBGUg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796778617;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YWT/i1sN/xrP0xU0ECM6lKGwRoYwxfuGbH85LDKKD24=;
	b=IZVre7qoMXXvGGnZETZk4OK+XFWf53XK0WgAAJ+ehlyKgTsV2hY4hgtxaaFKgt+nmpihn+
	pemWe3uIBF48W7/Z6iBoBTwm74Aa3xe5FGY82oQTlyWku5V/jOjqK+7TLkTm2nf2jf3MnL
	cNn8iSHvXuzg+t9ETmRNj+zCVVB/Fio=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=JLXiybk6;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf03.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.52 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-6767d92cde6so229257d50.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 17:10:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796778616; x=1797383416; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YWT/i1sN/xrP0xU0ECM6lKGwRoYwxfuGbH85LDKKD24=;
        b=JLXiybk6G7HnAv1CevwLHL+QYNUZCSXmnA3HNvKSBsMct7ZrgJbkndRodU9RgBJXEO
         KYNjv+RWAF5HOZxbbhi179MkiipI/HhZhXt2On4UA3r18EvvVe8Z53ud3U2/BAX4n7Yh
         fEsVnadpOyWHo2sa3cIg3gwEVKh/rbnAm1u8o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778616; x=1797383416;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YWT/i1sN/xrP0xU0ECM6lKGwRoYwxfuGbH85LDKKD24=;
        b=BGNEoTnXTUxdrsBAkNfZgO3MqU8fvmTgzONbtTnf0NYvT3Ymx8lKU3x7cBUdANUNL7
         FtijiPkmk+UZ5Mj9cOCCmGq08iovCrNY9Qa2RaJIujr50ErT1/Sd92oh8d8vby4Pioah
         POYNn35s7tqIWBtB2JJBEsdIvj9XinvC5Gjeix6epw4koAsh6wUW0vuXALdIuSRMcqwG
         e64mtKMfpjH34dRDafOVD8qUoLFEqwwubf11HWvoyhnNHEIKhysdABoIUH3lfGzgQopS
         zjUMtKQBYavITnYSy3h6ufu2/ZxUW9bK4gXc4NLv4aMZqqIJVV3MmakEUAMEAb9nr9Y8
         wvcw==
X-Forwarded-Encrypted: i=1; AL+hErGr4ph2VpOQxoLsmCtCM9YQjJU+vgHkmbKAvVQh/cVO6oXNItlG6trNOkUfdldHQAdc/l1+9uW7dQ==@kvack.org
X-Gm-Message-State: AB4q+uHyLM1h3oFyl15Q2cL2i+WzF2kVrLJstgG4E1Q2nJNZz2jvkJWc
	7C0Kd7hngM94dVXsj1HgkNLK8mfxHlMT5pibvsSDfrlCR6qAGU2xSBBuedzmPr1/SWg=
X-Gm-Gg: AZFdTZf4honQLDy+FOjaXqzWEAs7obMNENS61cmDjkdgdsdEMv9FMpDH/WybW8WGyrX
	hvJCo5V5xo4iUd8tp+TE3bNlPCuh3JwULt/t9QOjskZH+/yc+hQRBVcycYe7jqqX8Gn9besfnlr
	m7ie/TQHmr4LTPJCUMM+i1+JhwOp02Bb4MYymXEqtQtiMFPYeBlXJjTywy7RxCJtx01Qs2NRiPp
	2Jrtjlbc5YEAPUozvkL5ROUya3yNnSLPogUGkfeDPGx4aaIG47qVf0ipjmvlEkWCm1X3aqmetcx
	vQSkhXjX9kFS4epEVWwiVKzLaVgHtIByHbmpwRahZfbd0+mwxO7RkYXOly+Ph9KvH16MNeMl6kE
	k/8/qOJEFTReME8hTCRFzpOFeEnFwW45YNfcCKm0pH0RaahDyZm7d+d1sOpAr4HRwKkVLDYES8Y
	Wk9ZDXcI1J3cXs0lOhAS4XlokusQPkyLf9V6VYJX+ibooUtPOcjo1yyZPXvqAV4HelvOsX2jJwG
	4Xtg3TjEfKYOqibDEpGe6UkLyTlK2TWQEINovy+NZ3COSxq+7rHFnwQc567rMobeHQIzYtft4je
	RU4/fUhx9z2GvXVgbz35lu8Dm6kSSsPCEouJ+V7pVrD79dIn8z6dcqFRV0Fjhf/cmEllLMmWYj9
	QuFWt+w9ebyVxgwEAssSvlDtoQFjgvfv8tnCwvgl/kOSv5643Qzl1Twtumq9IwYmKaZKXtzM6CA
	pG9PYdmQAadz09Q+NUm2aLIqN7BTuWBwsC9WPe1xysXxxRTWPrNqoTd1+bIOHXEptugxhgZkTBl
	x23VPlTSCOmazInbc8=
X-Received: by 2002:a05:690e:12c4:b0:67d:ea44:ef04 with SMTP id 956f58d0204a3-6802db62cbcmr454566d50.94.1796778615919;
        Tue, 08 Dec 2026 17:10:15 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cb12cebsm616128d50.19.2026.12.08.17.10.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:10:14 -0800 (PST)
Date: Tue, 08 Dec 2026 20:10:12 -0500
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>, Tejun Heo <tj@kernel.org>,
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Muchun Song <muchun.song@linux.dev>, Harry Yoo <harry@kernel.org>,
 Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 linux-mm@kvack.org, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Vlastimil Babka <vbabka@kernel.org>, kernel-team@meta.com
Subject: Re: [PATCH 4/4] memcg: charge kmem pages through the objcg stock
In-Reply-To: <sashiko-outbox-255283@kernel.org>
References: <cover.1796670031.git.chris@chrisdown.name>
 <2788e8100836344fe8609e7b2934fdadeba496e2.1796670031.git.chris@chrisdown.name>
 <sashiko-outbox-255283@kernel.org>
Message-ID: <axiqdCa5_GN-jlMz@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 079932000E
X-Stat-Signature: 885a8t4ntdggrdfbx1b4o71p6zqp1cu8
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796778616-838817
X-HE-Meta: U2FsdGVkX18wo/ERFZKNjdApXaF+PH9LWUgpsYg+ebUOBmJtmg2zIAsRuyZrzAIwGpyQ8wbj60P/Gqm3z1HTJ0CP1r/dLXOzvlVeabnfgfHIVd0U6hq2FKkFo7+clKjG4oi97hzq6bTo7RbE2YQgw/zdrAk7CsiDHShDhCVMmN1VCTEg/MREZTHMgpgagr8JBxOcasGea3/IeTgdwk146ZhE1+niD0qHrxk6GifQ9tpY5F9AoTbUe1mtPm37vopjWxKp+6XRiZyCy50bUzzudRJw3UkAFtIRGgLkVQjRBlE2zvY8MmXYej5fDK646ScfyBcmowWNHxXgi87l30feyzQ1UtLSzen8u6quB8wKZQPEKMki+XDe2eDGYqZz4lUi0uVe0Ua5u2CfuzWZzFYMkigcH2OO43h/M2uAALiDWU4RLHL16d2Hv+E2gi+oyozI3tuorQJ6y1SUfOc2s15CvFlIM4NbNZtonZOvubZYLIHaCiN1i57V5XaVLaSpGtlDRz8XqmGA1ePzY1jLyjSjwHT5VQqAjdSlANAcKVxIJZKoMgf2wLHl8dbC3K7NdDNFYk72XHpkOqs63WsGEoHc6o/uyB6wxPU1+ONkaeDwfev/LqEI3gKW13M4rD2C57iQbANPNZ2WqFIIIfIGN0sHxWLtyUpcVTMjOPi/0FJ/rH564r7JQX5w01PqE4WHfrjhsp2Og/Uv+Bffg/PZsxyzNflIceZeZx5J2kyYivvit7d1PxigEhD+v+GkpiPPiqJZAk8TCHqg9mgCZ5gIhdofVu2HeWZbVGd4boeB5Cjl76v7eSWQl1CA17PgePf1gsn2BKAJwf8smt5kNP6pACa/PEhB5iz36SKm7SzD1pLKmaEIf0y+lYz/6Zr6rYnz7stuoZ65xmFbsMQm73f4g2vm1CBd9atTI1JR626ryHgglfv6b3G72/vFZ1t4sz1OwTUvKmQz9dn6dudWJ4zU/ZQ
 yQzWDppN
 9+rvqg3IE9ToECgFZtA/jpJTzZi47avRVw/+AsAO+RRHz5O3DHSQOwsnNGALJAdAzEDv5DMWL9Z92TBYEZAZB5m1uPar7v8iLEPQsxfJ8TPXCHpQF5V/sfjO2Nch3PXXE5OSv/dw/DYTi/TeF2T3AcUWYdoABrIpv9trXphbsItL53SUIdnHTyRxtYKt61RAvJ8E0d+/DUnvt5ZlcP/VaC9vrVLufNG7hCXWykbjkgKFhWOyfKqO6aRXXGxsZ5v+EfoCiip8ca+2aCAzB/Z8Jtu4MxLDWn5rWggTzdadAY0TyLVj88UHocHSkZarhtZS8WlyW/9/UpiMM07tIb2SfH1xJL9hyQdlPJk4Fi+lPb7jUtJpar2HLdaI2bRYbeb+Q8hQkL3t2FK+e9yQ0KTPqebKPvhNERIZ5U1atZMAMB7tAp3Ccgw1UjqF4nPiRXoxzr8il6UQe9T3RwlG0ACzCQCBScq4aZgUcHrjjap9HwWl5prWpgRoMThhfrRDMMwujGS8tnaIRIz0bsR0syyeyL4b1nJpqv9Z1iq6YW5JIfPzv/PdUre+bFEHA7ZyBtenDipB5InlIfZvpl5VVja2510FGURguvN5qLs31r7EjiYX/wB2XN1zFLMzY9dRcxUuw4DKPmJzDv7x1m0ZoAk6gqkhRo/WjB8FwZKvnXW5Bocng9FRObT33t+MZUNCiGJYfPGQ7Yr5SvQw/2TLPZStyGtw0xIJJJnLMmZFHs9wgSI54EBkAyQfcDH5m3nqP+5E8tXlByfrdfXSBcq9I5YL7mK0/0mCAOPVhmi8F
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sashiko-bot@kernel.org writes:
>Does routing all kmem page orders through obj_cgroup_charge() and
>obj_cgroup_uncharge() break per-CPU stock caching for order-6 (64-page)
>allocations such as 256 KiB GFP_KERNEL_ACCOUNT kmalloc() calls?

It's not as bad as that, since the charge stock already misses for these
whenever it has something left over from a smaller charge, but there is
something to this. A slot is trimmed to 16 pages, so anything bigger
usually misses the objcg stock first and then goes to the memcg as it did
before. Order 5 happens to show this particularly.

So in v2 I'll charge and uncharge anything over OBJ_STOCK_PAGES_LOW pages
directly, as before. Here are alloc and free pairs in ns, in the same
setup as the changelog:

               base   v1   with that change
    order 4     143  104                106
    order 5     173  186                170
    order 6     255  260                253
    order 8     378  398                382

>Can calling obj_cgroup_uncharge() here deadlock in NMI context or violate
>raw spinlock nesting when reached via free_pages_nolock()?

This one isn't new with the patch, let's do it in another series.

