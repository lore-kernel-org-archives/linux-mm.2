Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DE6CD606A327
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:58:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Uinijkka
Received: by kanga.kvack.org (Postfix)
	id ED39D6B05B6; Tue,  1 Dec 2026 04:58:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EAB9F6B05B7; Tue,  1 Dec 2026 04:58:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DC1606B05B8; Tue,  1 Dec 2026 04:58:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C08836B05B6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:58:53 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 464C040DEF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:58:53 +0000 (UTC)
X-FDA: 85494965346.23.02711A0
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	by imf18.hostedemail.com (Postfix) with ESMTP id BBC7A1C0008
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:58:50 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=Uinijkka;
	spf=pass (imf18.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.171 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796119131;
	b=iRK0XvFEulzn36iGVVQY8RLxPByp1P75nRsGmlKslTJ23EsQe0IJOCdBSOtnERDZanjGsg
	m6dcDcgKvS0F7iQGq5AypjQ+ueld54XuSjxAT3JVnQV3p4EG2gRbMPrk0DjWKM0BlY8PFS
	kIHPVNMMX7tkLvaoCyVNZ/a7STHJkfM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796119131;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=6/0gZy5Ge3RcBcnF3dWxz8w5i2qK6N+kiJsp4G062/k=;
	b=txzytydBh8LwJWY5kaW/fX3L3B4MUXT+Z/Zll7QElJwdKfUPJptntOsw+kvDEpbkC8x6a1
	3PxhBiG71VIOIFennsVuYe/t6guFwQUIuWdHs1FE0IiM5ODgKV1z12Gy19hDm6XZSk2fYE
	9dEMTIBKeHVEY/uwXN+DIjo2hKkf4/A=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=Uinijkka;
	spf=pass (imf18.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.171 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f06ff94acfso55358205ad.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 01:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796119129; x=1796723929; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6/0gZy5Ge3RcBcnF3dWxz8w5i2qK6N+kiJsp4G062/k=;
        b=UinijkkapZ21HaHMlgOcGxL9qw+rlSyqNH1N/MOyjKL6puW6YKEdIxvWs1UmJUdpuJ
         K7L21B1S5AsRt1OwyrjqbRxS+VbDfCute+x0/w5+ZVtuyk0XzJ9S9lIiq4OxdD/PU35g
         tl7tKdUyq+6szTlZ6cm7mj7ug3npb2GHnV3UlJoXp4HILeN/eZYFQ96dTyQDQhSDtHXK
         fKCkir1YSYl8s80U+25wM0kajgkhJSCI667qNA7P3+e7xDQoOxsWVDFpaYJqoXY2ddUr
         70tcFOGtNzeMBuo6+i9brOhSH4JbiYt+hEJ3VQ0c54qSsv9yswUecdytl/lnNODPQiJe
         tajg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119129; x=1796723929;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6/0gZy5Ge3RcBcnF3dWxz8w5i2qK6N+kiJsp4G062/k=;
        b=F985bIuN3A+03lgGPZ6PWxleQxOlMjtt1YopkyMK5pamKeZgewxulu4qvMoK/bZC1I
         GuOCbpGTopefOVv6lAJKDvQDSzMLS8SRTh0st0SJioWjHiWcmaaSvfiDfO1tgZmfCN1P
         3WBmhY3zFvt3rB843J4TyeSQhV5rxDfZcctp7LtqETjv9SBJgJy1NLIc7HDJW7V0UimA
         4SvjQpuFYGsKgVHWG1NV3qZFyq9htJr1z29PtXaMFMUbEEHMYAZRtGxrYNUl0kT79twi
         1AePDG65/rtK4Ox9eWHXUV0NJ9kbEXi7tggJzxFkeisG2HE4BtVX/3U8H8SDzbwKq5Lq
         q7+Q==
X-Forwarded-Encrypted: i=1; AL+hErEuXYYc47vIdaJSs9N+/xn/bLqrJTp5HwverFO2QSPKU/1Fzr4F2kmI5GvobADQuOGE0hI0PTPrCQ==@kvack.org
X-Gm-Message-State: APuU4Z8YTnW83xdmdRT2MhbQG5qW9Ba1Sj6xJ2V3Lx092gL9cFE4g8ir
	b+znqJMEDSTUjrzob0nfCzvriIaRhAMvtPba9fOxUsZtUd/IWRsOa5x6rQcEo/fUP10=
X-Gm-Gg: AZFdTZdLZoPQk5kKZxRICJjsAV/2fVLPMG0I7Kr9zbZ4bIsxWhdd47cqASh7c6n1Hhf
	qFUu2ly78ZLBwHHq8iRV6kkQ7+AeZ31Vj9rveYF1osaixuKc3pb/YuO7K2dkjYGrLITaq5iWaK9
	4pIoyA3yrrHSNvEFOkqPQMw/UqnKU57dtJWNNIEOM88TnnP6YBst86LheaVbtViWDdC0Nyh2UxL
	QiIJX5FZAWiPFtlGvvogFkUvTLkimWi6gVlAFX4x7a/jZXZiS9nJ/Ov64aK+SNvH0naixDk82vL
	r6cp4txA0VR0mBYXZyGDJZdni80uhSwB53KyxVjkwYpGu+nT8YIxyTZq50B2hQYDcOkK+KNc6ie
	j5OAu0QpYnHTBTzC2F5jAqJkV4OXtXKQTuJKmXSf49wJ7aBxtWAZd+gKBh8GoW5xYLZ8FnOgMuz
	bZd8Oc10NFu9D/Ex14EGLpesCSYUSuopKrhSO8LLtiJtZIfw7AXwBXgnG5DrYjzVi/oU27QcCW/
	rMkb+G7ijPct501K4ecuA/CpknoRHYyqLUXWSeCruTx2OYEaQuwyp5YLsr+VHvgKytSpFHK9pcR
	hTgKC+kZJyFX4C3AKVSdDvj7aYRA5qkYSpxNm/S2K+dYgqhpyg==
X-Received: by 2002:a17:903:230d:b0:2ef:f432:3fab with SMTP id d9443c01a7336-2f03f169933mr356276775ad.43.1796119129053;
        Tue, 01 Dec 2026 01:58:49 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.97])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f120016sm181481135ad.58.2026.12.01.01.58.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:58:48 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Oscar Salvador <osalvador@suse.de>,
	Mike Rapoport <rppt@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH v2 0/6] mm: Simplify HugeTLB vmemmap optimization code
Date: Tue,  1 Dec 2026 17:58:34 +0800
Message-ID: <20261201095840.3034368-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: BBC7A1C0008
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: porpqnhd1qobq1q5sj64ka3xzqqthbf9
X-HE-Tag: 1796119130-134493
X-HE-Meta: U2FsdGVkX19U1rNFPq/kbuDm8Eo6nc+NEKKFx5A7Wm2jMoW2OvemRma49w9UIae2wjA4EwpFjLzTVckKaANO2v9eShgQUduyEDmRsLo0WcjafEwu4YarT20VlWwN1RNBJXgup1K+53xVPQp8RYJg285bZuF4Un2auSo8s4d3cyFI5sh+jCo0isp0l4lUascaNV+4OeioLwXan9SEUftQtuAdr/2qEHbVRkCve+3f//ONTyTo1ceCxwh7Ev49DEbQOYMeYmUubaVmxU1z/H6vZw1ofiIVNpxYyxq6O23E29ClDZWFJfuivlXabm9fOZkTHJxK2sn95H1DZJJynJXq3lvdBD8OL2GyNJ9t4VCp/GVsNR1iPns1FfrQTrrilWZ9grtGP6AHOPA06R8godvBxvUSc1oyY3YCqqcx3BvGOS/VFC1NPirzj0KpYupdVldYF1siGdMxXFKGzmvhvmXk/C8MfBJ8Y64OvAgAhPwbDtwRcGDagXCE/bsBiZOys3iSnGxfoJedQZkQ4gi/40g8tN3ou0nu1KvgPLxSN4kuTbCG4bUhI5ouVh5gXiz2QJUhXQsA53qO+l4Yy687F2cE0uRDQfwW5NQPj9Sz9Yc7Qy5A0BQ0N1OkmO7h3g6aI0rqdds/URItHRL6S3UuzFnpfOuAX8Aeh344RAesi4M1GuVJGBFH5GbNnYyp2d23evEUtHR0eV+JxlaLTtyaqJ02Yz50odTtjqTwk7U+WYCzHIlyLY321xF0aWZxbkoosYt0H08olBciRfMxsKi/do+uJ5UrqySyls2ndosDvqlG+9Oq/YDMP7bcTDNYLNegnJcYAoFZD6iqqB1clMl0J8yq/mJjQlvTLGzbTrcPlqvtowOaSCj99T6SH0auJ8BxDBMqQdXDPV7stbTTG6NNouj2Cpw5HJckRJx80Kvnk+I6pWYr2uiVTh5F09Ft0zehx88M4PJ+omY2nyYjcHbtHXr
 yRHqob04
 apcX7ULFhgAlUxkCjA4cYktw5QeVcyfAxkXCkiYY39CVO8zCdxizX2ROQ1SoxvoKd6CComdg7SYH51/8B9MlKpdLdrKnmZNrJbNbuLD/co/0OXuMUMJPeb6E6jJaxDVCpDe0LdRrRpQtlZVx9x2AXuVQ7l5RbgkVKQQFGZdCg6r7yI7HXh7v0kE7ixUjk1i+wpZ2wH/TTBEQr2wM4ZqVRw45HkwudGD9cJJyLqkbmduugIutlnANbhTF6xH6rcrKPDgsInL+btZcugoMGE+tEOmF68TwfhmcaAH5MSHc/ieJ4XEpw1zlHTpnIG6YdIRA+bzbYe4BpXR7FciTkNl7MyJ1ikiBTxs+gLk1CfFvxTUs1B6+w5YfiBUOqoWA3Ubjfu5NU6HzFIp6yKO8LwBT5lh6lF58nNjjtRUU2NfJ4T2NT/ewSGraxx/6vGgJOMIGO0PfJxrf7gUtGrDSOSHH3VpSHtFrAfGOE93vlV5QGySp2ilYmHHHFF6fpCUkdkNw/Org+uv1TVgZYYI+T0UeGANZZbQ7xJ9+jWBlo9EqwaOCiHqP9/xzE2fRbew==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This is based on the mm-new branch at commit 872ceec1e3ca.

HugeTLB vmemmap optimization has evolved over time, leaving obsolete
and duplicated logic spread across the implementation. This makes the
code harder to follow and obscures the contract shared by HugeTLB and
the generic vmemmap optimization helpers.

Simplify the code around that common contract and align the HVO
implementation with its current behavior.

The first five patches simplify the HugeTLB-specific implementation.
The final patch centralizes the support condition shared by HVO and the
generic compound-page helpers.

v2:
- Make the !CONFIG_HUGETLB_PAGE huge_page_order() stub const-correct
  (reported by Sashiko)
- Mention that the batch path reads the enable policy once at entry
  (suggested by Lance Yang)
- Document why the optimize path still requires a zero refcount
  (suggested by Lance Yang)
- Collect Reviewed-by tags from Lance Yang

v1: https://lore.kernel.org/all/20261124110530.3004071-1-songmuchun@bytedance.com/

Muchun Song (6):
  mm/hugetlb_vmemmap: remove the vmemmap savings boot message
  mm/hugetlb_vmemmap: fold vmemmap_should_optimize() into its callers
  mm/hugetlb_vmemmap: drop the redundant hstate argument
  mm/hugetlb_vmemmap: open-code free_vmemmap_page()
  mm/hugetlb_vmemmap: drop obsolete restore refcount warning
  mm/vmemmap-optimization: centralize the vmemmap optimization support
    check

 include/linux/hugetlb.h              |   4 +-
 include/linux/page-flags.h           |  10 +--
 include/linux/vmemmap-optimization.h |  14 +---
 mm/hugetlb.c                         |  14 ++--
 mm/hugetlb_vmemmap.c                 | 101 ++++++++++-----------------
 mm/hugetlb_vmemmap.h                 |  45 ++++--------
 6 files changed, 64 insertions(+), 124 deletions(-)


base-commit: 872ceec1e3caf227655a58f7407a9c8493dcf56f
-- 
2.54.0


