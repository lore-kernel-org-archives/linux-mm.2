Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F06CB606A696
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 11:22:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y4Fhhy2X
Received: by kanga.kvack.org (Postfix)
	id 14FBC6B05C0; Sun, 27 Dec 2026 06:22:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 127AD6B05C2; Sun, 27 Dec 2026 06:22:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 014FF6B05C3; Sun, 27 Dec 2026 06:22:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D8A546B05C0
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 06:22:42 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5D08340447
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:22:42 +0000 (UTC)
X-FDA: 85589525364.05.0A3C527
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	by imf08.hostedemail.com (Postfix) with ESMTP id 8C79416000E
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:22:40 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Y4Fhhy2X;
	spf=pass (imf08.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.52 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798370560;
	b=RwM/D0dArmqYVsSuOLX3ilJGhuhSnf0zhgKTiwTNOvOIYeL3AT3rESGOm5PIF9U4e833XB
	X6y1sYBlzEl8ZdMFlo3MTIp0otuHGPirNxWhx24nYxdiLxz47uxP44NE3yg6zJx+vh6Voo
	rejYfr4XH3/rOvFSd54U1Bzcsb8eiF0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798370560;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IPMikSrO54mUqEseiMEyJvr30hgvz/VSdxGii7hP2Eg=;
	b=xqN+hPBqgC17bRMLetzXzgJybdPNYJtL8XDYmubn1uolZHGgkfVgeoo2uvPzDk+nDzjm2W
	IvPvo2D6kTpdziVs/0N3nU5oJPBlwzU3ic0h2MBdxSqjaTjdaxOd7Yvt8kywkOEK1Qb6lV
	vZsgb/PzLhVHZPtxZHXukJFskdHCeHw=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Y4Fhhy2X;
	spf=pass (imf08.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.52 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a3c08d6928so4746725c88.0
        for <linux-mm@kvack.org>; Sun, 27 Dec 2026 03:22:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370559; x=1798975359; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IPMikSrO54mUqEseiMEyJvr30hgvz/VSdxGii7hP2Eg=;
        b=Y4Fhhy2XMHnBSMGDtoSCDUkxQrihPCpDaXh3PIvczDVeLKjxrSEAoUNIkZNRiZDmRS
         MVMtnph0X8Lbup15j15/3z0CF280jAJOF7vV1qI8Fo8yZAxpQfQiDn/S8D7khK25IB1l
         RcuBObZByRFYXSWzeFwzOlnkt+pDj0NJ+q9U2lzjp0fTWtUbFZQgh2Pu2gzWe1AU1FB+
         fvXAfxmLqQPr3QXfWLlLzu/36LLc/Ti1pH4rZ299jg9o5GF9oAsSSFwziYj0GrRaVCXi
         VhgJetz0ByBeax8XKxoTKqUiQ7cPd4ATZk5WYqFLGJnx1xHRfkBuLhSvG5Vg9G7Yl1ah
         gGEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370559; x=1798975359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IPMikSrO54mUqEseiMEyJvr30hgvz/VSdxGii7hP2Eg=;
        b=Qq+5s728VkJ60cySZAbaUbD6OgxJnTS0AW4X8sbCSqkDrohM0UCHQ3pwQp/ko4TUTn
         F1SfSCBCqfMxzShajDi/vbGvMtJIbLigztC+qIaasr7sbiP2jUQA3PBZZ4rFmDQvXfi9
         Mx4qIpSkrUpivWeFWllWbOEi/zWyyezRkCr2dIAHoXKQXQX7WpcjwKkhm2MJykVcdL6P
         f9BnU2V4sPdEBSGgJRvoA9D62kNgNDr7gOz/71oX43F+VbM3ASY+VH3aNgNf9stp5XJP
         km0Xnk5ia/2lpzBVZxTCuPxMSjtpDM1MQ+ssCQw1CCHmifnlhHqkE4JBVYXUdq8MW+d4
         gkvg==
X-Forwarded-Encrypted: i=1; AL+hErHGg6+OhxdAxB/KdYc79lKOIPPywb9iShDv7YsLpKRaLoSYzadgBu/ll+v0LWls0mBiixGa/ZeTUA==@kvack.org
X-Gm-Message-State: AB4q+uFRDJE+gYVH3WQ/GH6v9NELCT2uCTXrBgl9Aic05t4MWtsmKFsM
	ti+dthQLMSO8/kNOyJdwPSnQ3p0jXS6qFyimyclv62N8divKPPvEaWhm
X-Gm-Gg: AZFdTZcZiJQKC3xDL8MpczXJSPdKUsYZYT4AQV6w41w2gInkBftBp5CFX8zeyM8+UsF
	B87zovsj20+Aer4XVFcySyhXn8NxDDcwUyZzSTZm4d9CAwK/kLVyW2G9MNbfcEYeQ+7pYhTZgMw
	pvbPOTxqtjbTERfFWbsCNGhql7RK5i1HCvgDmyv/rJzVNcyeawciLBYJFHw/YFz4Xfnm0+4ykGA
	pTrIVld0LFweT0mfwUYetsxXQkRP2cub8OCoZriPfGMz7n4acQEB2MPiy50bc0cH61ALB/F0pKC
	8p/hk21B62g6rS9z+viDoOPJfSpG5QMYtSltcJ0NiJcqKVeQUoIrP5dBcphoAP8NmN2p6rP+j97
	UZe0I3NFhnP0ij/znSaZzO3DWNI2zkVgWsi+wIONU3coKE2P0yHj6ugPKG02Z2ebBGMzxssnMdk
	dlJv1F2rdMZqxFaeL+DlrIM0Ld1muee2WLKkgoxyiW+hI6rOEDykH9M1+X6oig6QioPTcEXKmFM
	ZRzlUEodOEZyxpku+GCWZ+mJTKuPBdyH+nDzDpa/2pTCGFYJ1vzsMXwTgmkq33ATEEYwFVoansa
	TCFzi0kx8brvcWJjF+fiqIJdjEFhwKhkbV+agM2UIE4gybjw88LRJjCCjiYqu8c=
X-Received: by 2002:a05:701a:cbd6:10b0:1b8:fd6c:9cf1 with SMTP id a92af1059eb24-1c9b5bfb285mr14470080c88.6.1798370559333;
        Sun, 27 Dec 2026 03:22:39 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm74371157c88.1.2026.12.27.03.22.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:22:38 -0800 (PST)
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
To: hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	chengming.zhou@linux.dev,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	kanchanapsridhar2026@gmail.com,
	linux-kernel@vger.kernel.org
Cc: rientjes@google.com,
	willy@infradead.org,
	senozhatsky@chromium.org,
	baohua@kernel.org
Subject: [PATCH v9 01/10] mm: zswap: Iterate over all NUMA nodes in shrink_memcg()
Date: Sun, 27 Dec 2026 03:22:16 -0800
Message-Id: <20261227112225.32140-2-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
References: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: kk1bxzeauf69c3gkj5tqs3j4j8ftr1m7
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8C79416000E
X-Rspamd-Server: rspam01
X-HE-Tag: 1798370560-316415
X-HE-Meta: U2FsdGVkX19384qJr18unM+IeO+qbiLsgf4mHLzsPC1avLrk4ZVfDisCC6o1A6W5XM0pR9qsHxPxWhIFcRpta45yLgDiMvubP+l9aFxgI8cLObivygzcK20ajJS6Mj+kBFn+JrP+UGpO1S2D4zTiMlbJ3Unv6QkvxUKJDLH29fyr7UMyzcM55PBModMOQvVSHEKHkMAXTFHouex8x/JeukEA9fdeWWwZunJF8vii/GZ6UNlSSC31aR6OeiwQ6XQpIbrlupWmmjY07+A0wns8VpC188ylCyGgYcYgVvuqZW36pnWkwL2iFila5xT4tbGu8M8jB0oCsBe2I3Orj+KGsQm56P+zh4QYMpV+5FkDrvSlc/nLo+myUzR7AlW9sN/5/dqhrcDY1rKzxi8oTC4ooTqMzVVQd3GFh3FqYxnxvwMbzslO8/fr9Lwnl4OvSFbbjdtjFHi6Ks6BnIKe6OVL1FAjX4QdJfBLZBDeDzoy6mM2ob4ZewKk8qWisVGMJacKN0Qv1aQzHqyHL0xITlveqRY9Muzs+DEUivImQpt/I0MxsbqDvrpLKculFr/LYPYl8h85ogsD+ueoR6cDO2lk4HlJbb4GU3JmujC22ct/Z6WE6k1Q+wYyFfbXceLtgJ6x4B//EU6N88gEvvPF0I8ES7E4hnnbdqGha9FeUMz8Tl6C6Q9NuqMERHycrbbH6/WPiArE85iOVW+Ef52en5HU0ghC4f2CgC8i4nynYx5lFWpzFdAeWmNRx505Gw8IwMtNitKUSXc5Ekp6AtnaddnNnyOL+DIyMF46K87XOSuTDX6ytNmgXeHQ7/rG3/Vo4DjLwxMHGEUMFXAudBfgsNLGnp5OgIS6lAQaNKd2+tFvDIsD0WBU0Ma2fq39sbmuioKM9eFNJKfFiECV/roMppOzTKG57sicSToNvuZbxkUb0xaIToyZ0HfAPSZeSO23uWBYXOzZtGbpcmH51jDTdOl
 WZ6ldz6h
 ELKerWVuLHpi4d2buRsJZDQvKMO8YIfh4LHcICwarPdKDNQfPS0ZUzVw0zIkZK7vIrAapy15slaayu9El/bb1aNFmQGZZCYKh9ueBTZWa8lMNHh3IkfQ9jhg2GjwD1ty4jSKlUbpXy7A7X/Eaz63Jq+NLwWkuJcRlGLB430wTQDkFh3Xu+fn8AajAHj21/iTkYwvBEx8xE0IX0eSayYDMc24HtgWHslujfSAHDtrv78Q41eY0DBxwlHWX+Wo6diI7bAS8Qct4Ih/GI8ckG80tckbqfZiaYlWyBwtYOX7Q33N1fToRUcfWmpB8wY1nHK32O5K3Dr9PMPjxq8pSRgIkvcEyfOA0CYmu2hRq/y8P4HfEW4jKIkjUFfrqJ8R6WLNYAyCS0BuEzw+vaIH93cnevbttt/kQoNS+wIidS1vq/7n49ECVivj88HzzlnStvwQYbUclF5PNo5GHETdIMcuEm0IiOXdE9rOFZ/cw6ziUKMG6X6bMWuSI9yhaUtuXxAKH15qXIu3GkpTXkkebT2QfZ3+nuWDMlbQK4OBj7PPd0B8iVEhGny9nesIRxlo4MLF1qsDkpc9R6bBgh5tPsiKq2tR48O9PCIc7zKof7tHR/OusIknbN93AGwGsHG610mudJE+mpUP8IQetGyiUL0qxYVfBeW0gK49UiKIMl9WX5qb4HUgZ6iKPQceQaUxeVml+xD9UJ/I64hRKuWYRPBjJ7QQIA73D5tTXvw8Xz6Wkg0ky1FQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

As noted by Sashiko in [1], shrink_memcg() currently scans only
N_NORMAL_MEMORY nodes. This can cause the zswap_list_lru elements
belonging to other nodes (e.g. ZONE_MOVABLE-only or offlined nodes) to
be skipped. This diminishes the effectiveness of the zswap shrinker from
alleviating memory pressure on the memcg.

Implementing the fix Sashiko suggests in [1], by iterating over all NUMA
nodes in shrink_memcg().

[1]: https://sashiko.dev/#/patchset/20261208063714.20814-1-kanchanapsridhar2026@gmail.com?part=5

Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 mm/zswap.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index cbaf928f869a..43146c997299 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1424,7 +1424,7 @@ static int shrink_memcg(struct mem_cgroup *memcg)
 		return -ENOENT;
 
 	blk_start_plug(&plug);
-	for_each_node_state(nid, N_NORMAL_MEMORY) {
+	for_each_node(nid) {
 		unsigned long nr_to_walk = SWAP_CLUSTER_MAX;
 
 		shrunk += list_lru_walk_one(&zswap_list_lru, nid, memcg,
-- 
2.39.5


