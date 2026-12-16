Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 75437606A339
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 13:34:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vyEykO+x
Received: by kanga.kvack.org (Postfix)
	id 8D0906B05B4; Wed, 16 Dec 2026 08:34:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 859DA6B05B5; Wed, 16 Dec 2026 08:34:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6D3646B05B6; Wed, 16 Dec 2026 08:34:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 432086B05B4
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:34:44 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id CC1D7A0726
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 13:34:43 +0000 (UTC)
X-FDA: 85549941246.05.C5AF3A8
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	by imf02.hostedemail.com (Postfix) with ESMTP id 15A3A8001B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 13:34:41 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vyEykO+x;
	spf=pass (imf02.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.160.175 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797428082;
	b=hUvfcbmAElwpxgDcWFNElbei1kb6JA9lmy3/9S1IlghwaZKEL2cjrFwcdvMNms6/9MZOLw
	g33hL2W6LPQhUoXTxyEDP3edrAyXo2u9EnE7moh8fSj6rG0H0MLuAoypE5eIuPEDYD8xfR
	lzvus450+AElHhetpjRSdWQ4nOqS1LM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797428082;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=nJtMMum+WmzuWWn76OLiOO4wqmfQIqhEz2q+gGvubCA=;
	b=j60yic854NHlU5Baj4zgoDLlyr52LFFSV2TPaLCek5PQLLo950RNW8gDcvP3KYMWvvR6J7
	saSPGW8dgS3hj6UizztKB4Vp4VWrHP3v1zewRAX3dd6ek0FZ0hHNKrYPAi2gyUbLToAeMu
	hL5yjj0AF9hmRWtBV9U5Y5drUOYA5Ec=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vyEykO+x;
	spf=pass (imf02.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.160.175 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55eba406428so20111701cf.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:34:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797428081; x=1798032881; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nJtMMum+WmzuWWn76OLiOO4wqmfQIqhEz2q+gGvubCA=;
        b=vyEykO+xJMyaTlvrA5g+/+7U0DBaX5EUS2P0nBLIoB7Ai3rjd4YgOQo55kGAfgnaxi
         016TSqFGAK2uO0fQn8m+Eu3jzLYfa1VegrHg0Sv1UhtbK+bLkizti2UCB9DMhR3860FC
         QaO5v004WiTwDUEJ7AktdR5GXSzykLongvOM2C/BU+EfWE94KyOuGyNYKg4kHlo26E1R
         JCPPutiq6HQR3nHS3iSqVbT/ec5QKGZp32bCoBdTaE1Pll4Be9h4z/LT9W0X5piNhdda
         +/Ujffp06E3RO//b5uVO/hUK9geTBq3seFypmuLpTyuJzInkHnRJSO+dYLFnzPjk7RAh
         JvaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428081; x=1798032881;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nJtMMum+WmzuWWn76OLiOO4wqmfQIqhEz2q+gGvubCA=;
        b=mf+FqSwLRxJm13Tj3BU2AvTr1YvdfsCnQ8+vIZHm0OCJiy8Y5WhMZfmjUrcTzzGkSr
         GFVmZm4LZu1GNYq1nI/1Wlc7QMOxsc7XYnBeRKpkxEBzo9g3CGNj5n9jRw3qy0SKn7ai
         A9/0rT1mytMhfS5SmxhxqbnOTGcR9g8h37VEnWEGIcZ8pUTAYrGpkl8z3q/VcMwWxWFP
         yKpJcMfQEo/QzmYlefPLG+537vL1CUsCQCHEPj/hmLS42pH7DyEPe3jRmKT7qmp8OFgU
         G9yXnkIyYkyH43WU7IAWD6+e5mrx+SViexDLEUXVIPj35Zgrv/cKNB6nFdpm4YMLWx47
         WOwQ==
X-Forwarded-Encrypted: i=1; AL+hErGpjmWtTVGSw/arUa6luKKsn8R0Cgw3TEw2hELu+Fb4aQBGrrN8PPgyyrAmLXdtBl16SsLRJan4bg==@kvack.org
X-Gm-Message-State: AB4q+uE+hcrkuUAu5MzFddsl+SvfYcaIuom28FefkFk/xd0LrktOXqf9
	4nqYwSwxZmX6ETDC6RS3kBm8Ia2sh4rRb6FIcLMDoft0JaoVxXXVx+1o
X-Gm-Gg: AZFdTZdG68eCvXUkpbOf6rWp+gjifsSAceDiYA3+JCVflWsiOvyuxKscgdk3djw2/O8
	21MU5hgasEHuF1Y3QyyXQcMdQLwhB1dx8fK81sibQUz9ETAmH/j8pgWt3k3zPQwMQwb38n/GwZZ
	y/6a2npc234+qkuF/oYGNEFgJl50cewPAJlHhqUv27dQ+RHvM6W5aa7WjhW4f2YI7GavUvndDIo
	n7Dfwbm387bkEF4fSKtu97XftwR51T50qghCnZrV5atN4HTtkLbrgK7leZTE5tFRS2GBGx3zvEO
	Wy8gYhfmJhmt0k4r/B/ES7UY/Nadu7N/TrmNuZCjq1J1s+Be0geTM8+zj0mNJi1o4WZH+EwnSeW
	N4+H5iAM6xUDrbYKyG68aLmZx5qeg8sJfULDcZInpdMbVG2Wf2cvJJhRg7FutHxo1BMyQimYcer
	8ph3Kluk9fMm4kLGY7KaEsYgEMxE0ZXo/4bcjPFhmK6WnivNMjv3pOpU+XQ0V0HfiLohVsznJI6
	3W3e0Yp6jq6x2eeLES4vNTqh/rEZTrNWSEsNuihKTnnE0l3PuduioRE/gkrNDw4LLEqjRfVwV62
	eyb9cDCRLKk/VN1Nj5L8cPvxIEUYkv/t057WFqfzfYmFaZFh2PTSvpK/kqbfIIInlhj82e6ox/T
	Ir4Cj1g==
X-Received: by 2002:ac8:570e:0:b0:55b:fb2e:a754 with SMTP id d75a77b69052e-5603fd77190mr32361791cf.8.1797428081075;
        Wed, 16 Dec 2026 05:34:41 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:18::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b1e3fsm19349471cf.20.2026.12.16.05.34.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:34:40 -0800 (PST)
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Shakeel Butt <shakeel.butt@linux.dev>,
	Kairui Song <kasong@tencent.com>,
	Alexandre Ghiti <alex@ghiti.fr>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH v2 0/2] mm/swap: make swap table allocation more reliable and efficient
Date: Wed, 16 Dec 2026 05:34:37 -0800
Message-ID: <20261216133440.3663947-1-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 15A3A8001B
X-Stat-Signature: 7s8yeit5txacp495kt89rrden6u9z4ak
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797428081-34737
X-HE-Meta: U2FsdGVkX18SoCS+LwlUqoOgfdeiBKGC5ifUBbgsEClVLGCgfNFUpdnzGHP8aFIPhXFaJbkI9uMxyG0EVl4w1jBj12HFy9h+V5aliwVZmzc1afzM+F8Z7qWt/hyjG95cVAE9P8U+XeOaePWk4CJ2/7C+wknexXD8ruzhTQ944sqeMjOmqnsUB+at0/4iulUMTQXpHlgUnM9amU98P5e6zh/71BpO5ZIE/AeYckF9nCG5CKkWq95QIGpezBCGMKnL4p1Lrczjtxl76chB+2aXfJx7+o+qvEwE+29b9Zst4LCmxhqpMIhLWDZuOQMrknaFSDMfcRg7g5TbqCIw2AFqS1Y0gVEyFLsuW/mGdKNAUFdJwZSrv0mU111xUREPmpvSu2nLrgfw56fXT0oiFXV/cDSiCy028p1xYgjxhD0fLqCiwo1/kYgXkYPZBYlctnQ7rkfaBIWown02YzsoILpOBIp2MjyZfBNucYrzQ5uhadjSN8ajyVlNc3lDV4Y8onVG6LDpv+ODMjewd3y7oHyCATauyKwA2/maB1UFrW8oHM1UXvL9rymiPc2DZ5eeh8+axCahRXU+7fofoFBP7Cg1FrGw8f+OxWQ6Bn8O8fjvQdq6BKgBBCGIsWNcBO7W5f0w2qns05IojXe4L2yFNMdmzB9VqnNnFi/964e0spwOHseZmeb2vpx1v8HGWXZ6d72Ms1YwX2hh2yr8sfYEsfISrgrRCopibCZUDy5V8VpmcRrCwfQJsIG+AedwDKt2mjbU7uCFrATGvU++C6QuPKUzu5Fa9DsDVEEIi8rETUa8sdi7n3iPNbr6yzpzRY6aylWRwOALTFq0VaTuP2kPNuZJGMlRSZYXjNg4eSllZzYkni0snmnA8p380FhfMf4v3GwdaFJ85ckfcIVmrM/Afz+i5UZsW6i7npr/ejQh4Ypp5TaukZM5ybxGcqDVsIas6GITo5cgWErQno0lzIw+Y1Y
 bhijlQNt
 0TEIXad+nI0HcR6NK6dDI1d3b47I/FgV3oAF8C2ki0EmpCJmcVeITPunRH6hzMiJkM2l6e0LBkzWZOOUFsYEppqkWP02/WCxrLz8fA1hHZDFGSbddokkcgDgbbqsTCHOZNCVD3GGKMTUYuapoTELSblT8MXWtVIKlxciwI8j5wpQcK/9+b6dNKzaHDV6ZtCQHaxHgAWkufOo8RnZNJXH53dQsrNEDEnMfXg9Ezj5WMhNPRrka3bjZdwaCAkJktlL7amJeHC2b8iEgJADEQL3WPwPAIGFBTggrKgZZ8gvU+orKtrJWpUbMz6TjalFs4QkffJ/N+qBDsVh5O6uE01aRAhgg+EbOXuGkXbkkWTV46he7oJtGv6yPLfXozeB295i3vmEnqXOhs3lIWNhl32d0RDuuvxFh+2LcbtsQvlXxlrG1Ze47PcKUxmECbJgYXmlhis3GtdMLqoOIYoc5eBIbDWKYYREhcnlpexH/9GpO9ONSkov38DniuRxqkfMPcq2oXZGwsB22JQ8LwoAL1D8v3bF3yBilU/XoSU2QvbUnmhRIndqBNmrIrWK/+5HpPV8eYcy+54tPC8ae2G59uvJ5M/iF13cp+nJ5bHJPAFjcnTu4USAOmpCJF8WffXrdiEE7sUVIFwC9ml78bZFbHVFu5LfvVX/sKXEq7hsgNFqkCzMXE9DIi6mXosUJB4LZBtPg12lA72MTijw3hndZ5JIRoWwO8PwXOtzrTYboA08Y3sC1YlXoongOGDKmsA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

v1 [1] --> v2:
==============
- An additional patch to use GFP_ATOMIC for the atomic attempt, as
  suggested by Sashiko, Shakeel, and Kairui.
- Describe the worst-case in 2/2 (Shakeel)
- Additional testing results
- Added Fixes: tags, as suggested by Sashiko.

swap_cluster_populate() first tries to allocate a swap table atomically,
and if that fails, it drops the cluster locks and retries with
GFP_KERNEL. Neither attempt works well when called from reclaim:
- Under vm.defrag_mode=1, the atomic attempt fails whenever there are
  no free unmovable pages and no free pageblock to claim, even with
  plenty of free memory, because it doesn't pass __GFP_KSWAPD_RECLAIM.
  Patch 1 switches it to GFP_ATOMIC.
- Under PF_MEMALLOC, the retry can't reclaim and has the same watermark
  as the atomic attempt, so it rarely succeeds. It also doesn't pass
  __GFP_NOWARN, so failures trigger page allocation failure warnings.
  Patch 2 skips the retry under PF_MEMALLOC.

TESTING
=======
In a VM, we fill up the system memory and swap with anon and then drain
it, so that swap tables are freed and reallocated. We trace the system
to see the successes and failures across 3 runs:

                            +---------+--------+--------+---------+
                            | vm.defrag_mode=1 | vm.defrag_mode=0 |
                            +---------+--------+--------+---------+
                            |  base   | series |  base  |  series |
+---------------------------+---------+--------+--------+---------+
| tables allocated          |   17029 |  19861 |  19927 |   19901 |
| failed atomic attempts    | 5954896 |      1 |     13 |       8 |
| retries under PF_MEMALLOC | 5954896 |      0 |     13 |       0 |
| retries succeeded         |      25 |      - |      0 |       - |
+---------------------------+---------+--------+--------+---------+

[1] https://lore.kernel.org/all/20261214141729.2689622-1-joshua.hahnjy@gmail.com/

Joshua Hahn (2):
  mm/swap: make swap table allocation more reliable for defrag_mode
  mm/swap: don't retry swap table allocation from reclaim context

 mm/swapfile.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)


base-commit: 4e808629daee8d03cfb93f5be71b9eb22a91b8db
-- 
2.53.1-Meta


