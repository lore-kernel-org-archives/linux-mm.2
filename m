Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 491FF606A6A3
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:39:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=NyFznAQX
Received: by kanga.kvack.org (Postfix)
	id 266376B0604; Fri, 11 Dec 2026 11:39:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 23E616B0605; Fri, 11 Dec 2026 11:39:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 153516B0606; Fri, 11 Dec 2026 11:39:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A328A6B0604
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:38:59 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 42802A0B22
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:38:59 +0000 (UTC)
X-FDA: 85532261598.09.E7A72E9
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	by imf09.hostedemail.com (Postfix) with ESMTP id 2C617140008
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:38:57 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=NyFznAQX;
	dmarc=none;
	spf=pass (imf09.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.51 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797007137;
	b=Ko/4msVm4l5cey9v+g221koQrveB4N37cpMa7tDZZunC1RSvLLQGF8hIzFOyoO2a+ckZYp
	7aXhpnneXtQ11lRlFlpGM34ZDfoBm7KHd6ZKtyWXuRwfY3e8mAsV5fs1PL20n2bToo8ZSa
	8hNTuxRxjJfaD/3z6gl2PO5ogqOTAYE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797007137;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=rCfDv247zolDm/+i9QmmJ8QoGCqniZ4i/9snvQFmrGY=;
	b=xl6UkhrT/m4ORfpZtF1X7cM4VQudVBPrRBedB5NCe6Rk8kxRpsNi9devstf+THSHV7j9AJ
	EIhWuvh7eOkPX1e2IMWTs76ZCGCDntVojlCqepiTp1Yo/SMhhVHU6g/72/uIXZNZ6d5g7t
	YIjr/+TajgxHiiejgi2qMjQbgQ4UCjc=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=NyFznAQX;
	dmarc=none;
	spf=pass (imf09.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.51 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-9217fbf97fbso6332686d6.2
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:38:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797007136; x=1797611936; darn=kvack.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rCfDv247zolDm/+i9QmmJ8QoGCqniZ4i/9snvQFmrGY=;
        b=NyFznAQXZbo89UFOblnzp4Q7J3dptPSRfFSZhmGcoaztT7tS9dwTHvLi7RUZfo91A6
         S/o/0UnNcTLBF8Ky0qlHraP3sVWASDxFgVRIC0cIuSYZMJ4tT7Y4LwQUmvF8rX4mtZZa
         bBSUSTHFfRa5QAagpF2yOMr7lkP5SrN3chbkBIE+vGDWMoG4DnDI+ToOYm3fdi8hEpLz
         NeaPZhA+yqigrJnZSyteoYnT9PLLTd9m56owi3VgesjAZaQgCVbma3DeaJiuaIBj+V4N
         YZO4ZMhmyCC71/h1+bgFSc7cs1up9Gd7F7YCRBYew1xi7OXMF4Q4JWetIJpK+Mh6XOtM
         t1vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007136; x=1797611936;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rCfDv247zolDm/+i9QmmJ8QoGCqniZ4i/9snvQFmrGY=;
        b=zHMzivjY7fPup9Vko4fOaMGLd2qei7IebuyXRhzDbmDHdYnnkVoe8rXugvTn2e0/09
         AGI4FmKUl65d7MxZtcYNBDgXd6evi3Unbdn9DIC7+A1qKkeKbAZ0+iTr6YlzhZFRZZSv
         iVq7HicOsSXFzWrcjRlq2Q6WSfzGgRtMc82EAjPXi/tzSUZtz4+2CdjmZYyW5fcKsOJ+
         /+Dmi50YjFkN9+xpdHBea5PXseQPN0xGSwVBwhy0fASp9/2/FidtE3ave6wtJmgkO79b
         OC0tLqJ8sRAguOJZod+DWzyFbCdYVUCHxBark47iGw9TiAALZAOwb23tqBI0BaA0KA34
         vjpQ==
X-Gm-Message-State: AB4q+uG02rt/zOe3aYuxmJZKcSTrQMZlh26odxHEM70lY85LglUmuqng
	gLz9rGtTHdbC39fef0XW1zSUxSXDbQIoED2YQhn1h3mL77pzWtNPpny8WbxrmLnrYls=
X-Gm-Gg: AZFdTZenGVJB2tXO3lRFQ6BtndWbz3DWmE9xuufuwAf331dK6PkscEt8RCWkHod982x
	yr2GA0DhoC35rzn8BeSzsXvp5bC7mWjsEAPU5WlmA1sRRRrNZ4yaTIpmCUI64LFymI2FDWAyh8r
	P7AW12tfUFWvZcjuS74KUJPe5lIR2vnsWNa5R9B2SgQEAbEkXAWpXPMiOFWVBJevDxOzQOaDzOD
	70TE3PlTpiHyUnNucC0zU7R8EzJv5F3lNxikw5eokiBF07+1T/4+YnBoDTIuLd7SV3dDynziZRm
	MCm+Q7H348s0k5s/An07HC17TIabqYuTxfQ1Y2SDwWMIBdx1YeeyTRRt7d9mG4I15ycOysM5fRd
	tmfYWhWpmizGpZQz6RIbzuNbHTfGK+J/FcZu+Gga+SxzSXh2tVU8PrImuq8X7TdhwNi6etCLOwF
	Q9gVu8ox6+jKpTnt2DeH3YSD59u/gV0ewOsCDu5Jpg/4EaMLm+4MduKV6Z4OSQcvdHNJ4/g612U
	0VZyd0GLG8EbznbEvL06xnAjzB9gF+LOwYfa1YfFq14M3KdG5/1XP++85caKTD+RWdWeuVU6R1H
	GKeXc/SefVxGoQ6uU50fWp0qzpaEibKM04GAxtU8S+dqVBDNUUeYqdHskMpSu92lh+cJtq4TPKj
	9W3PdPjc=
X-Received: by 2002:a05:6214:20c7:b0:919:557c:f0a1 with SMTP id 6a1803df08f44-923e53d9292mr46606676d6.24.1797007136244;
        Fri, 11 Dec 2026 08:38:56 -0800 (PST)
Received: from [192.168.50.180] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1819dsm25179756d6.42.2026.12.11.08.38.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:38:55 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Subject: [PATCH 0/6] mm: fix mempolicy bitmap and memory-tier state
 handling
Date: Fri, 11 Dec 2026 11:38:36 -0500
Message-Id: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywqDMBSE4VeRszaQBCmmr1JcmDitR7yRo6KI7
 27aLj+Gf04SRIbQMzspYmPhaUwweUahrccPFDfJZLV9GGuMGjDMU8/hUG/eIUr72pWFK5zToFT
 NEb8hRa/qb1l9h7B8b+i6blj/PclzAAAA
X-Change-ID: 20261211-mempolicy-fixes-0ba98494990e
To: David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
 Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, 
 Wei Xu <weixugc@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797007135; l=1136;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=xVvGk1D8Upck0DnQ830LJTmxAlz5UStIPxuPXBYXqj4=;
 b=n7eGU6Z96QfFxzbQTKdfkmMYYyJjSHGTLz0qd0kxy/HlPzxJ5263ew3vHnCth+IOgUNAcH5nU
 lRzwG1RRMa3BhRpd14V1sGOIJRfp5jT24ow8KYhyKufFyWqjROeDeOU
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: edekmj5577kahoujtum4nwg1q7af3nox
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2C617140008
X-HE-Tag: 1797007137-594549
X-HE-Meta: U2FsdGVkX1/9X1XU2MxDxEVOKE/t1MqWrLRx5WU7YoM3ooZfbJ1WrTxKY88KosUDC2JFUQZxz8OG80GZ3hUepUAJqyt81Iwf60YTPhOx1yCVRIRCnD5DAQK5M2UWYSY8+bKePfIxse/CBTxydKYj7oUco/l0SyjwCcJ/Q1kKuMn3uo1S+2aVLJCyq35rQ9H9K2pdhZ0cjYUsxvucDM0ExbI/0PqB75NF/ZltnkKDhujvU6PJbTIGd8GYEO38Y8KoloaeCjbGy4Ge9ozQSZ+4Bk/yEU+EgSSII1YQoGmBX8+KBE2y5fFxQWnBT9a0JDp4ib/LE9ULL1kj0YV6KZ9Z/iIWqKR/SMJDLl05myrZeAgxl68OBi79wUDz5FLKIFJN68p6wrfaE2R0+VPBNOwpeI4gb3UTph/M5Pv5F5XMEr+5OIFq8G1g6oVrNid7ekXRf0RG4WeKDtt7nCrKf2kanbgFOupB1IUhAm5Y5z+nkidTngq0OBAAf/Phq5Pk4pS0bmShqr00WgD4CGdhlLEmmdN3ij/sPd46jOmF/EnGCBmWWumEDbnpesRaMdnedJpaqEoc1dPU0WkfJE+WB+eNg5k22UpxgUDY2DK6VAWyT6n5MC41R0KueiOw2monzVSBRh2R0j9foBiusFOrHHiu6Q0KQRjdE/LVYsPaEreO/6+J6JBLDJhyJTNA3a0s/aFYvHuYVW0F+oQ+ZrMad6L98oVe08boAf3+GGNaUoJiNnjVVsb67g8biY8sg6wSJQa7gv/+QxJBjsLtKwTFHLN7shZR4exNVKiKDs73H1tYaW8J/qGLDzB8HYjnCh1OmOWbVtW7pq0wnukY+A5KRwLqH8iwLKNbjjqhqajlOHdQ+PBi9ZyiGQ2rM2bG+Mkvxv1Gs9qcqfroPeT8ceZUariM31CbNR+tFfEwpeoVpeRnLWvwmmxIK+OC2nVZueCsDRhWRTHJBkVncJJ3DX368U9
 9XWhDzAL
 wUNrN6jff7YUDvUk+xl4YbCjsIWVuo/QKgwG3eQGIU6oaBJ+aMECqW/xNf/gXXKn2rYn8l7y5yTUaNacQeNziDLSOvesPc5yFhfq3RFDJV+1vcAmoBGmY+cW9CV3gDFVb20Vfx6i4bq5dSIkCgfc38j0LrKV1LXw5OdnBZhDad6o6xn82GOIHPi9SgzyRL5XJKtQBtjZRm3n4JeqyNOMjaSQGLnETWcw/sMQpvXOPxwdzH+++4qmEkW7wKEMdtj2ZnKWCnCtqK7ZIt2/4hHGO88o3/cUFmY4QsocZodvFUy2/w6eOubWdh8/WXDbznz5wA3VgWur9LOvcgzMjJke5fGzpy2JCMcB3WZWxBXuzWtOaXvapPJuqTTJN47bgCkapK/Tz9HJAdQgr+3/NrxbG3WObvGDAf7dLyEUBQ+8/aSmzBxm+9uInN3Km6JsKHrpg6L0W2F1xyy6YPbrPZ6feU9AxS1B8IpLkTl9RnAkiWLYLgk0eNfe8VSyS3kJn3ZzfpEVsqsIDYYCXc34=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes for 5 sashiko-identified bugs in mempolicy and memory-tiers.

New selftest for mempolicy bitmap bounds checking.

All fairly low priority, nothing major here.

---
Gregory Price (Meta) (6):
      mm/mempolicy: respect the size of the last input bitmap word
      mm/mempolicy: preserve the user mask when rebinding preferred policies
      mm/memory-tiers: set the node bit after creating its tier
      mm/mempolicy: check the output bitmap size before rounding
      mm/memory-tiers: mark the access-time mode read
      selftests/mm: cover mempolicy nodemask bounds

 kernel/sched/core.c                       |   2 +-
 mm/memory-tiers.c                         |  10 +--
 mm/mempolicy.c                            |  13 ++--
 tools/testing/selftests/mm/Makefile       |   7 ++
 tools/testing/selftests/mm/mempolicy.c    | 113 ++++++++++++++++++++++++++++++
 tools/testing/selftests/mm/run_vmtests.sh |   4 ++
 6 files changed, 139 insertions(+), 10 deletions(-)
---
base-commit: 4c0a6ba4032362f1949e83fdf882d2d288379080
change-id: 20261211-mempolicy-fixes-0ba98494990e

Best regards,
-- 
~Gregory


