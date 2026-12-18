Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4AF88606AA8C
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:30:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BJeJ797L
Received: by kanga.kvack.org (Postfix)
	id 02CEE6B05B2; Fri, 18 Dec 2026 14:30:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 003D06B05B3; Fri, 18 Dec 2026 14:30:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E34456B05B4; Fri, 18 Dec 2026 14:30:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 55AF46B05B2
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:30:21 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C2EF4A08B5
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:30:20 +0000 (UTC)
X-FDA: 85558095000.28.32AC8B3
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	by imf21.hostedemail.com (Postfix) with ESMTP id DE3AA1C0016
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:30:18 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BJeJ797L;
	spf=pass (imf21.hostedemail.com: domain of lylin1023@gmail.com designates 209.85.210.171 as permitted sender) smtp.mailfrom=lylin1023@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797622219;
	b=e9E8O8t6C6H/mTnKp1c5YvSywIBA7z4tPU7DMy2h/llsfklrtsrUe5UOL6YmJk+UBp6reu
	YKKaG438eqDVes/dO5ahD9Jawx1MMJ9lU/oIFrworuhOckX/APsvA864kWowDxn4TzSPBe
	lhajuXfKNCQ2gpmtIeH7eNHDnUz76KQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797622219;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jhm5YUjvvmt/OGhwhyI7lPk+0NjihS7rl4FNPXThCH4=;
	b=yIWEyWrV9iRjucrIq7rRCMB9vWzQKeu3rS9sSQUfNNdl5YCfcgf/4bQ61kcfXoTyFqH1NF
	JiMiLiUbp5MLyJMNt/535gWOcYJ0GzP4dHFIPRn1FcZJaX0foVpzOQW/aItCWpnYE9Aue+
	IE9BMKlUYJ7CSDR/ZQq2KCxYc9PsVzE=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BJeJ797L;
	spf=pass (imf21.hostedemail.com: domain of lylin1023@gmail.com designates 209.85.210.171 as permitted sender) smtp.mailfrom=lylin1023@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b2f59de176so1642649b3a.2
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 11:30:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797622217; x=1798227017; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jhm5YUjvvmt/OGhwhyI7lPk+0NjihS7rl4FNPXThCH4=;
        b=BJeJ797L9BbbV7dG5ROTLjeG+7/dMXKSzfU51AgI/QtdNkbKZIxPVMYwyn6Xhpj/YF
         WMDL3DV4JXOkl6xLpXpnmbV2RoBJ1ENrlw/h1QvDntgFI9qJKQizcQsaA8vWi29KkkGz
         bOqbCC+khRwiIWqpcc0YONNsz0Sp5/fSfrSVRTSaxNfavCpPMnvJzHzYn6pdw/l6ymln
         lMWFoxjcqbH+YXkEK9XtEMhvdV1QoUFJrd6HVAWi9k8tBzjnNeWeg0EO2rKaoCel+/vO
         THeXH+oq4iHZkHm6In0XZebYaEA2vaxRMPJAXHJXqsJzJh/g9Nz+VsahELgz2vCfc3fQ
         Gylg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622218; x=1798227018;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jhm5YUjvvmt/OGhwhyI7lPk+0NjihS7rl4FNPXThCH4=;
        b=fWgJCQPrMjTu1uPY4Ylv/I6hWoENg1Za9hc04JoAW90YThV7gC5whtw/IiXVFoMU2R
         OMk75ZQ5Z0l6d0T8xwc9/2iMjHyY7sjJJRt9qosDwv+h52EWwF1PpKOVgNXGJ9C7nigU
         go3s71EVitP5tWixkoaf/qV0D5j5bZBSOsogKF51mh8DqOQMkmx1ZeuiuEKBfSQxnEhz
         HgOaiquAWlEmHbZQoae5vvUylaCuE9cNUx1Sv02BBG+Gsm4bSduCiaTa1nWdccw+CvXU
         8ONvLZHPudgkGRD+q9IpbIIEXDvh/8/N7cGf4YiTBAPh0PU6yzxRry3CyW5uPtT24h3V
         9e2g==
X-Forwarded-Encrypted: i=1; AL+hErECSgJgI+NRNW9J6qFts+QTKSvtRjYtI2NuBG9cdWxGhXS33Gu3CdNAcQyHt5gJLmN8ky01Xy0kSg==@kvack.org
X-Gm-Message-State: AB4q+uHAacC94O0HP3il29P+9fhA9FBe4hadxf/Uic4DFwBwVjxPpX85
	tMn9SeLKAtbSgiB+ilUzn1ZBjx/0idh3g4Bs3qXcy+MZzyaTqQtQqysz
X-Gm-Gg: AZFdTZc+VgVXNwO0bG1dDpapZthZKdF+/ReclO3zdTrsg0rajWUNAM47l6U9jQynCgI
	i/Wb8CzAxKc7GEYmJ4jCK0hdmm6F3EyyNQ+NQSZZpszDpk77OoMaoCpqN5YMDuq9VNhWc/HAEpt
	Kh5997D0uDSu1HCcxBncnesH1ZQGw7FWO5MRfCyq51Lm8iYBXBdjqEuxEjxpf0KaKGoMVrhGuwF
	3CKg+N5llBQWiBnMYRkJM5sPiCHud8lLbqbizZphNf7jnjOs1hTFUzXFnE1r3m7rhaHMVJiYGLx
	Ntti2Jqone6mRC0IdD7edgEtl08u5SNtZXGFB8aKd/ger+AVqA0BDdUFY1DeWIhug6N3NKsFt2O
	v+7YRVqTmF5JthOL1zmSEb3SrsOGXyf9EYYICzzFMqy56cDYm+JD3mYwwf/sxh9QyBR0WgUmZrc
	Aet3449oHL+7KOQX5I1MQEjNngq6eQ7xjT1VhtGK4gXSiLOrcn5EtMMlZaO34O2PuChg1XE9H6L
	GYjwCvsGnVnf+p3rRDz5pcsko//ZPaXfHVrYqpPiD6q6fvHcdRv5AcLtuVqNFwQTzVCzX1ReDQt
	DgOM//IMWEqVB7t5MqxpgsrKMEHDpYUviyKN4XnuvXhjl5fhyGA=
X-Received: by 2002:a17:90a:e18e:b0:3b5:9d6a:ff85 with SMTP id 98e67ed59e1d1-3b9702dec00mr5055372a91.60.1797622217506;
        Fri, 18 Dec 2026 11:30:17 -0800 (PST)
Received: from localhost ([118.150.29.205])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c3esm11378766b3a.11.2026.12.18.11.30.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:30:16 -0800 (PST)
From: Kurt Lin <lylin1023@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	Mina Almasry <almasrymina@google.com>,
	Sayali Patil <sayalip@linux.ibm.com>,
	Zi Yan <ziy@nvidia.com>,
	Song Hu <husong@kylinos.cn>,
	Li Wang <li.wang@linux.dev>,
	Guilherme Pinto Barros <bxrrosbusiness@gmail.com>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/4] selftests/mm: run all hugetlb cgroup reservation tests
Date: Sat, 19 Dec 2026 03:30:10 +0800
Message-ID: <20261218193010.1244446-1-lylin1023@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205003359.261a676af447f5e8d90ef790@linux-foundation.org>
References: <20261205003359.261a676af447f5e8d90ef790@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: DE3AA1C0016
X-Rspam-User:
X-Stat-Signature: iq83honh73fffumzr1ubcwihtrtk9tkd
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797622218-222015
X-HE-Meta: U2FsdGVkX1/BlhhbgVsVvNJwvyI0hIcnbjy5J5ih9hdHm37RNAHjSdks8LEx9oh6i0DWCvKHAMcsWmy6p9U6+p7NDgRLtP39JqIGxUwJyBE6sLi8KQo2ZPvDDUJTLS5w1P9TOg31gzoKRpTdB5hgUdmJPGtnDbubrM4R7XMXMzoJOah6RNSuABa5UBIxOhysheD63hPcke/Tb1CemPuZmc62CDykOheoI8QVhz3ksDgQ3en67se3RmU5s27m3LJODZaRX6vTgyKUtmKcQyNuj5IBU+Z3fJNGAOweggau5Hgp1RdCi8J648qblmhpnRRUqsPQkhyBZaw3blqtkchUC75bkeypS1pNiNuzeIcf7qCECTU4M4HZ3QKRZM0rT8dSYX5pAvvsae8kb6I5VMbQHd9Va0VOlcSqGIvqK1B8Knyy7CUON0dC+tionGDzeHGLPcrpOvRuhRpUabQ+vmzf3fMnQOipLhksNvFrG1hIfjOAQtgyXsbwqDjcf5nbvgnvRchwqDGze4/F1WSzusZCqILcUQpnIJ33RC3ISuF8db5QF9Ru62EIfXQB6rIhq5cEvcilQivV+enEkgF1Ftaw4m6C5AASAOVS9RYZXN+3brG7169U+wpPqqRWaHbV0Wof8PYjDtdoB5/gjFrgRj44Ue0Xnlq6GuWIfo3oQXdE5QRcS8E9+4MhVV75VRiAEOQCB1GOKnlT+DpHNMw32z7GrVqtBohtQpJLNEWu4bNoY0WrVV50kE168z28ncIH+/T/vgBi3BUk+PLftV4WeqZq7zIeg1qepHtmRdEzNrl5u7OWRN9jvIgp0bEN0oA7AIiffBwJhqwpptcTU8EngqXHqyTggYYWthuqmTJ0FU6VZ2FkR5fW/cAvX9ssVBZ8qEgVMRK3NIMNZcdddKIyFc5GVgG5HlBe/YbJ4f9fS128k3OttVMPH1k6iGIoYRzbs/T/dyjshoXPdn3/BbQ0l5+
 bCJTZwAS
 cyor00M290ZiYRa3P3Or5iVL30L+F3MNXHsWGLWT3y2zi8QDPoW0N1SIcTUlzzaOmDuIlS8hfb+1wjoyuT9H8r2x1aOJLyNj2c6AA8LZIsVPGhtyo8mo+V3TfQIb9IKRU5rwjwofQu4wGNXXI1nG5wWrpLqZISaRcbDbrfTbZ2B7K0igDAqeBbyJahhEdFrluuRoL4qjstL+nFfJT1VpcKe7dtczmD8HAtQ8exXgbkmf/nV49CCFEWeHLExJZVWw1cnlEnEEgu+zdmC8Qls936XBTBj9sl3p1rCQB0+wvVDlF1NnMSF6dmrKy4Vd/CINbNJlaHmJmNj01VgRnu8vWp7H+5H0lk63TQe57siS3lraq/DDEwdARCLo9IHx9PCEeDZ4OU0IchbsRCkVECtZt7L7dYHDjlEWpBu1Vfkq5fvj7j2hJX5KyhhwLizwqHFjBzrjfktdgTVZDMtqSpBAYQF/UKSKl69Ie8KTYWVftlzecD0staEZPAnJUVB5ODmhX7CrFVNAUxqk+vN/qieicL3hUwWt2D39khdCXdfzZvm48pCJsFXU/GwfqkFP9pg9eYt9LmxLFskdlkWqkCWl/O6GHibq1/5RDYbUUwNAw47jxt/UcbSp7DCKopqlACPnbeclqgfp1anyQJa+Ba34SbNt5ihuIsWaADCqC
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrew,

On Sat, Dec 05, 2026 at 12:33:59AM -0800, Andrew Morton wrote:
> I'll grab these 4 on the grounds that they take the situation from
> "utterly awful" to merely "really bad", but tokenbot tells me that all
> this functionality (plus the functionality which the script fails to
> check) can be tested in about 1 second.

I'd like to take on rewriting charge_reserved_hugetlb.sh in C.

To keep review small and avoid mixing a rewrite with new assertions, I'm
planning to split the work into two parts:

1. A C replacement for the existing scenarios, removing
   charge_reserved_hugetlb.sh and write_hugetlb_memory.sh. No sleeps or
   polling: counters are checked right after each syscall, and SIGBUS is
   observed via waitpid(). It covers cgroup v1 and v2 and each huge page
   size with enough pages (growing the pool when needed, via
   tools/lib/mm/hugepage_settings.h). v1 is skipped when the hugetlb
   controller is in use on v2 and cannot be mounted.
   write_to_hugetlbfs.c stays, as hugetlb_reparenting_test.sh still uses
   it.

2. Follow-up patches for documented behaviour the script doesn't check
   (e.g. MAP_HUGETLB|MAP_SHARED|MAP_ANONYMOUS, SHM fault-limit SIGBUS,
   shared memory staying charged to its first user after that task
   exits, hierarchical limits, and the failcnt/events counters).

Two questions first:

- Keep it in tools/testing/selftests/mm/ with a small self-contained
  v1/v2 cgroup helper, or reuse tools/testing/selftests/cgroup/lib/?
- Is it okay to leave hugetlb_reparenting_test.sh alone for now and
  handle it separately later?

Until this lands, the pgrep fixup [1] and Guilherme's /mnt/huge
patch [2] still fix the script as it is.

If there are no objections, I'll go ahead with part 1 and post it once
tested on cgroup v1 and v2 and multiple huge page sizes where
available.

[1] https://lore.kernel.org/all/20261213105029.4146866-1-lylin1023@gmail.com/
[2] https://lore.kernel.org/all/20261208173952.565813-1-bxrrosbusiness@gmail.com/

Thanks,
Kurt

