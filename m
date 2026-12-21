Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2317D606A33B
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 06:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UJJ1TytI
Received: by kanga.kvack.org (Postfix)
	id 9EC366B05B8; Mon, 21 Dec 2026 01:42:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 99C976B05B9; Mon, 21 Dec 2026 01:42:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 83E446B05BA; Mon, 21 Dec 2026 01:42:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 57C186B05B8
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:42:50 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 886D5405F1
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:42:49 +0000 (UTC)
X-FDA: 85567047258.27.0AAD959
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	by imf07.hostedemail.com (Postfix) with ESMTP id AB15740011
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:42:47 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UJJ1TytI;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf07.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.172 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797835367;
	b=y72vOVaBh3AAlImpfk4qVP1Pbp1zM8tWY5pcXNScFJszjx+b8Oiu1uTS8niO+smDibnFHn
	8HgTEOgA+GfNVDUfrxDKhpud4FaVxUVwDwJtPHSErWckuhBfMHgOFKX7IXb/qRJxwgSbtC
	9Q3JMi9Oe5Oi/87PxH/ADdWFYRRu0fQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797835367;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IPMikSrO54mUqEseiMEyJvr30hgvz/VSdxGii7hP2Eg=;
	b=jnaBxM5sG9A6iddAHIudvAWMn/yS8q8aPHMUZKEz0YIacPV3Vtxd8odVbcKY6WLrQyV5ZU
	h7TMIe2kCLubAO/MSk76D7RPeMzNM5PPlahYabTaGWmfZvAxzbVp7SF0aOBBW9k4YRDfAv
	MzvoUEXZVTKg66w0jksMp2LBy96yA/s=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UJJ1TytI;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf07.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.172 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38ab58f2d41so1988775eec.0
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 22:42:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835366; x=1798440166; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IPMikSrO54mUqEseiMEyJvr30hgvz/VSdxGii7hP2Eg=;
        b=UJJ1TytIO5JqrRl3Ympk6B5AqRhnPRdVZjK+etLekkgjJ7sZECKeBhY42GCMidWV2X
         t5lEociG+VLoX6yfd0EpBJTrJ7uaPuc/lEVV9HKfPpf/K8aN5yjv6ztd1lxzWexAgSD8
         sNoANIax5bxv5NAsxkx22bSSI8FJXGgpHByVICrFpLIW//pOwPZbYlhhRDw+ytvM5O3R
         igKktnlLMheBiyVLHMdqjHAwxnXHabD0f3qieZSkiiPlWVQ9msm6lgMEjmfPJbxpEtG/
         Is7/5UbApRoXnhSTQAlcpmQS8WZe9Ps0I6GRXiZwglf3KqymvCHhkLsp/ClIKBQ1vVWC
         V0Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835366; x=1798440166;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IPMikSrO54mUqEseiMEyJvr30hgvz/VSdxGii7hP2Eg=;
        b=ahVv1Hyw1RL6k6tLMw8uykQSBSZ5Pr6gUieN6p9D/oxPL0pTpL1WHTqcz2dW8lbVX+
         X0694JoygG0Hh2FMzESFBJL6JSNyCn2N7Uf1Bg4t7RFLrY7jEIuwgSmeHKN+4MKVR5Ip
         Qj/RIipIihFHciC3wwSxMBuHX2M9oEQB0oQmd1ZAC0uSik593D98KTE71ALTasqWSuy2
         B8vHwVVGXv1ghwL8WA+coVfG6Phsg2pvUEe+XpeRv03o7e1OtK85Omi/F2xIPr1Lce9a
         8N511TcxQqP8nHCYyrRKZJhb+0Dk2MfgernmeyXCDIU9tLLcoLn/r5aZRDg7hYy/cqdw
         A7fw==
X-Forwarded-Encrypted: i=1; AL+hErHFouGLTpVKKLBDp+jbbGVZmIPQ1xyfctAPXXZCh/PiJ//cLvUo9aUh5DHmNI4Tvvc2bsYx58jyNw==@kvack.org
X-Gm-Message-State: AB4q+uHijqlRe4EUVxDVKHlxnGs4CcEVac2n/FVRSUvuRIi7eD6rV1Pf
	PVzOU8CPMLxTgCCuVr4b27oMTCikZmN8/sYq/iFsxJS94uWnyLnllogJ
X-Gm-Gg: AZFdTZcU2HGGF2s7qV39neupuiLv0tOpyqSg45SwUx7YxPMJpMheXNOAEW7OLSTX6Jz
	e5Ls180PHqA0KdyGflWs4qQwGRULP1S11n03V0wRwBEoAh9lU17ezb1hf39udnKabEvw73GA3Af
	ejZ7woP+AGbXwVbyADOfxi9fos0AYum3fLekA4t6gv1SJdHTJKmrRAkvXI/4J2VX4Xetv2njqQ+
	p0lnOMe+aI/KAw7TSp4mYB4gqUpxhUtTXGfZNubLIdc/7xYVlYLu3PWAjuCVW5vZhVn0LPitMm2
	cZI4HKssvYbTaeoNXA9NJuT/rWefsVfjLd7rFmFXW5aOVWY5HnX9zYEQUicVUgzzPMAfD2hnHFg
	dXmxkHDsxBG+2GVSZ2peNh3KGa7sXooh1fuwyJb4PpRFpqHhyZ89NtgObVxFO0x8AFmC+/zqMO1
	8DH2xemfECUqVYF1q42aAxBDshO/dhW6b6nwR/JAXFl7WUdY73ju8gNku1sIgo5HJtIhMeDzPvS
	R+8Rk/B6o+C3hVMoRTi8ygs3pjy8bZgeFcDgKJKmubBf2sbhjtfFlnf6RZRyTKPtpuem3GLRV5v
	kaOsSWjFCwt+KkdAKSRUkPIiFwjgz8jJ3GKmsKWwZJkV6ihF43ENTPu5Iu5DjzY=
X-Received: by 2002:a05:7301:19ad:b0:386:636f:c25e with SMTP id 5a478bee46e88-38a9a384bd8mr8584071eec.12.1797835366391;
        Sun, 20 Dec 2026 22:42:46 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm23283106eec.6.2026.12.20.22.42.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:42:45 -0800 (PST)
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
Subject: [PATCH v8 01/10] mm: zswap: Iterate over all NUMA nodes in shrink_memcg()
Date: Sun, 20 Dec 2026 22:42:29 -0800
Message-Id: <20261221064238.7333-2-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: mnfsat1cxfgc1rsq3jm3dddqi3oimh89
X-Rspamd-Queue-Id: AB15740011
X-HE-Tag: 1797835367-835939
X-HE-Meta: U2FsdGVkX1+wqdwLWjDyICNV9iZjkuGQWwgmXfEv9pLJD0GI19FHyp0Y1CQD+BSCFBJ73EAcXGMt4C4DNfAoHDkJJ1F4JvJ+GBwx9jPjcRHPmNyfap8B3pxcd3vbIascWUxpPpPFvcOliWVdW+ii3JmOyK66lAPDy8RO6LmBuZXlQ42c9gm/f4x2mV5M2WRnNk8XAwRXMVp2UhKZ5zznxOG2y86z38UcMC4IoU8y+F+IwbRUpnRs2c9NEnJLEdMFomAy/+TO5tXv05do0tR4u2riPqTP6lEVA+Uoqo7yC3wiKH3xsovrCicM7q1U/L+K9DqVh2KOA6IFkHs3/KOuHeU8D/thHVgOMdEJ6rxPAKHJeBv5k+Ni8v6pgE6Z8nXpXi0ZhA1vwrQy8MxDjeer9KeRBUPFYSpnSEp7H/1KiNZ0V28IxZwTTSEhHjSILW5Uh5tR8MyoKREIsukGM0guLTPAaTdc0zyNtrEwfSauC7vht7xypsA3/bNcSEvFkhCsneB6QMcPAeAaHqjzg7vw37jMpzHK18hFB04Qy176ES1l6Pm1ogZ7Udz1URdA5cjvRpFUkQau4z1E89MJ8bGNuR/NN0TuV5G7Z4wGzfAFqgoh3nftathR6Oaov1RO9GhCoqDpLyfDGBHJA4eTj6MaNSm1en02TSFU941u95ZvejtjccrA2l/Zv7Pa6bh4Rlq9YayqUKs5apNL+lb3hIFVu0isf0WSZQUFBmAoX3uheWsy7itZFwUn8QPSLhbR3USwVge8a/Vc8VgMD15J8jMeo41PkQcvFs3w4zKBxCVMpG+nJkFoOaoaW1Xkqd6B5kSYzmP8hXD4cgKbqzgF1FHOhK/+jt0UM9pK0PqUyPkCHDfcywOM6cgszNAYdH/yHRwe73Xjk1uau8L0RimhioQ5WmjsnXiSuUdFZMJxWHntmZ+O6v3pPhwz+OP2o41uQ3EpOHHuHlLexdh5lYgrOHy
 q/g0wcY+
 B36Ho046HuzBghFCrwsSl1+8VxtJRqJ0y58eiC5wJDws+tD/2RTsyRgzZzeM2plUlJFqS6IvCyXdAhLLi+nyMWbav3MrrbRoe9cjoByXTvHmgr9RJUzRIkj6qF7z6wn+2ZRiJ7bChUNAjmUxSV4os9vaytVbSECtFXxoZxpi1KC7XYreUVB5/M+xS0X5zQpaoKohZO9VlQH1e25THUPc2TL2M8Nxsk8XaR7NgSbZsp+UqQu92cg2612JCSX46HLdTKq7H+D2+D0+HWpwMgWvBUF6s3PF6iUeXKcCoEjNgOutNlxf4CpqTemW+4nWgYXkDp7l+3m15tWG2mOcQXv5eJHulXMkFTHfJkM2a5zMZW3rfxso/YzbdpCiCy8EA0wkOVyyM1NrEAtZOQkKWNfSFYwBN++Ne1hf4T/fjd6BpOOtpwGKJKLugVGeKTvwAM6ZyAmj0OdFHVg3noeJI3uGcHdk7JIMAzTzGa5Uj5bGQkedyX07sozg+8O43osdRe0D/F3ECfyUR9yfKSfuufV743jFReFpDLOEYxTyHdVFosdPoA2wFJUvbi0PFBa7qGaTmn8sPq6aGpeRZXXXMSiUDpzaU8XOKknrca/g04CzNlYDi1GIlpRfapOJ/d112sdNgpNXtyZlXfOGGjleQwW3L3HhphMZun8fvl2d/RxXx+uggCp/IVxz7SwGEoBHL4O23ltOVv87aTuFY1smwFRQ2jYnxHHRwfnfyA9hleaYATwjtJk4=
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


