Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A5599606A33C
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 04:15:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=okSZ351Q
Received: by kanga.kvack.org (Postfix)
	id C846D6B05B1; Sat,  5 Dec 2026 23:15:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C34876B05B2; Sat,  5 Dec 2026 23:15:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B4A1F6B05B3; Sat,  5 Dec 2026 23:15:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 8E0236B05B1
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 23:15:12 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 20EC61204CC
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 04:15:12 +0000 (UTC)
X-FDA: 85512243264.04.4D25296
Received: from mail-yx2-f5.google.com (mail-yx2-f5.google.com [74.125.224.133])
	by imf12.hostedemail.com (Postfix) with ESMTP id 4D79540009
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 04:15:10 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=okSZ351Q;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf12.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.133 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796530510;
	b=rudWm42jRYTl9KE1/oujPDBDuEKGYVRC84o+mW6kJZHG2VLxv+0ewq5UsRoCTvO/vC+IO4
	gE+gdvpTm+W35oVZkvz7he4nIoiiLJyCI/Nb8I7UVy1HPEktsGQo9SCrHVWp9Z+dB5c2zO
	omV7s1OvY0ixNy+sLfH6VRwmhTrIAiQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796530510;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=kf9dCXMxddXTU7yDL7LKSKkP0rTMaUQG/G2iCXZhJ2M=;
	b=4bTpGLwtKn4B8n3hr38W3P2xzeEgEzUqBaCfIkGFJB1y5OCB51wKxPhfhxnKDJuORTOUmL
	qVCz2/kE5KoEKkeeLmVXWY9wpymXlsTtScXWpNWgComcsrtMMdRZf7J88R4HJa3yKaoDLV
	7XD5G7fafcYSDXHsO/XVkK/Ab/hx2lE=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=okSZ351Q;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf12.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.133 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yx2-f5.google.com with SMTP id 00721157ae682-8b50788d48eso5429377b3.0
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 20:15:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796530509; x=1797135309; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kf9dCXMxddXTU7yDL7LKSKkP0rTMaUQG/G2iCXZhJ2M=;
        b=okSZ351QRyLb8gN58uxEaCllgIMNzTZMQkTYVZhQrs4foRmdsZQ7+IcI5al47rnfDZ
         RAhrou8qI8TficS5cs3hPfOMEy1TO6A8UvOwVVoWWJoI6s6jBQWUm10Aq515bdx7r1u6
         p+vKai7ogy7rN8qbNWs7tMStUF8PIhzTuaSB4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796530509; x=1797135309;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kf9dCXMxddXTU7yDL7LKSKkP0rTMaUQG/G2iCXZhJ2M=;
        b=k7ZdgOVVjC8R8REsYl32kk7KKymXNVG8/8otCCEPxBosZ+mbcCtOQzUje+IKgSgMDC
         nIMFHlemFZOZaepcwyw2Guz2GiJhcRvzXEFP2m6KTn5bCHredsGBL/y/Yzyka8BUyT+n
         FLkvdmApD8TUdYhUpGpWKhzMa9Gsu2NVcQeSkVkvoN//QpTTsn+/hJR6iNKw9417gVmr
         BVMSTnvdnPzh+6/2wmlKSbSS5Flim/FcEReuWG7NZ1CiycWHeMjp7mQL2OG3KdtsDGNB
         c8vXmlNCWMY8L8vPzTaG310RmjAc/fUri9CsqoD5gmuFx0Ln9d654d7MnmQEJ26k2gxF
         RwRQ==
X-Forwarded-Encrypted: i=1; AL+hErHI4rbkj24w11A8/A960g5bD/sRYr4vhy/KtGuDp+B2G+G63CvOLLDjTKUrXoR+AtqJ2yhrqYm/tQ==@kvack.org
X-Gm-Message-State: AB4q+uFXcN7iPZzqqunpBxwQX/z5SGftp5vhKAbun2o4nhkqL3XKXEB9
	2XVXGfF0pC6NFSUsEh+qhUq/p8ZmgFuynkuu0S6fRSFRO4fH8L7g7UjTHgLBzIVJfZlgOFam0fb
	R3jUzELbT9nAXcmrg+4+D
X-Gm-Gg: AZFdTZc3gt7mewsiqPVHu8S1ASiAQjGeJyL1GRTAj7mOyJM7UaaFY0kRGsZQ0oXM9Pq
	m7Kwz17XlNwpq1ZQaTE/I0xGF8YBGuY3+DnrjAf/IRNqtFil8Hc0E0m1sEEZ5IfqKJHbgXrb+bb
	yHRJvFcykQaUhFQPp0TcCJo4iSSjbNk2ims9U4zyZKRXxZmLpO32oTF/Z4Ggv2FiCafXikCq28x
	8L3nl/FKDfQ+bWbhJu1cyiGVdyrlnfghuR03xI8uhMFWo0vPj3SV+pWEvwArQhBTlP2tK1JvLo3
	0MWAZ7NUfPyfZVxsWGR6pfI1MJCpdMGncxguQ48ZjWw7guJgQ7exqFdyXUtQr6/nwMioBFhkxde
	4nc2X5TFUj3yNyAH9A0rJruigwWgvZv9NoiPUT/Vj8pj3vadYp8FrECaAqk+T3am541ZwyFraTH
	ABy/C/8ifwRwVppOHb6X4aU61h3gXcxqjdABwIxAgUmp613dYiS8TjKTFLpx2hqT6Rktor13CyW
	tgagBJhfTJcHHZX1mC+csiQJI9bjKnOS5c15SHsRU6QwHvvMVieDCflikiOHY8CaJFntxvdiloI
	G1nEu43/AqmoFLD3RsZH2y2W2dFGqtXghybOpQ9PUs4VUIWr2pflb7Z3YQStIkHHLRR6tKROtVF
	dOvFEYbQWUKUAF1atTd7Ck+wcX5Xj3Iw9WAkewpqwg4zXv+U9r5WPFsMt8lwg8zuH2+c2HcMbOm
	tgAdxXfEIr4NKk2yhO5he240Frdbe6GQfHCYWY/eUzFXOinnRkdHgNVffcCNPwEWjAMbnSk/ZRd
	08Np8sG/5i888ZFXfOuOR0=
X-Received: by 2002:a05:690c:3343:b0:8b4:d882:4a14 with SMTP id 00721157ae682-8b659db2b13mr26859787b3.5.1796530509318;
        Sat, 05 Dec 2026 20:15:09 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6604050d7sm28739717b3.5.2026.12.05.20.15.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:15:07 -0800 (PST)
Date: Sat, 05 Dec 2026 20:15:05 -0800
Message-ID: <cover.1796530230.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 0/3] kho: handle failures to reserve preserved memory
To: rppt@kernel.org,
    tatashin@kernel.org,
    pratyush@kernel.org
Cc: pasha.tatashin@soleen.com,
    graf@amazon.com,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 4D79540009
X-Stat-Signature: qz5hrwfo4rp7wcr9b8q7cjd3c9c7kmwf
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796530510-602494
X-HE-Meta: U2FsdGVkX19yx5bLaoXN57Fpr1LW/luiX/mBKSdnp1kKobV2R/HW8QQbdPY18gcdSGt3A2kgpU39cp42Lt/Q9Sn7cPz0sWKbEABytVsg3cGfDpYCsxL4/qel9AZy1d5Ywmlq4HwQCnRTvCUDBDpV661epj3uTdOAaeH4mbJrHLvY1tfrqlGodjInakXeNeGDprDZHRiIj5JzvvZre4Qh4Duj8U8q7mExUlLuk2nAjp4u9fSwD3sxdiv6WQHbOHXNykN96CM0PjhX00bJtoFdG/NT3ZO2xvTmaOPV9vj4qt3iBwWaq+qIqoqO8NNfVuVQTFEYCFRx84MhMyWlo01MHefANoB0LgB4/VVUUzzRIAcIXKuJ/K6lSr11U6K4uH/BIrF0rgWoi3TUcTa63/gToWqJap/4J66WrsHX7CVt7CMDuUL8qm+fHAh6BGjqSMkRrF0rAhCb7rsg6bA73h3jL0XFgzoBjTieoS2eEEWylZb33av1lp2VnQ4b8QiZBU+mgWeWKY60Amw4BzvD9F34it9p8xUtunVoigyMmUx1lVHaNDkvX0UxFX8NMIlznkoyC4gzEdpREJl60RfhrQnc7OrzVSaPubtsMbKfr7y22WU/XhPWIcawcYfMxywwiGS73V0t9hqvptGmEMJUR8GaDPOx3Y4xUK5A3TPk88Ff4Hdol5NoCX8mbg5RB3gpWqogkibp3UF2telvUoic68ieZyOY+4b/3wyXp+OvrL/Jr6NZ8Q/Qpcm3dz0Eo3PvT8H14H696BSPtT+etrqYm9Abj9x6dPpTwumiRrjE5wNHtAP57aYaCjXznx7FYz6TxQD7CAJzd64E2nmf7gcH4reujvrpkEDgwBRxTggKBEIfHLr0wbEKROO8oVsZBBW3yVLoe5uC/ZbAs4FU5GANtpANzM/zp/Uv1+j7EZm+MOWzbFgn4JxdUvn0Ny02tRv9nY1WKW2jZotfr2vBxlzf8qm
 ORfMo2cG
 nDr7InNvUCNBxtITaC6Bl0LU59wkW518JmGJUZccQiZ7gQUROMW+lSu6j1OLArtl2Int17QCO1ix1fNiCZNpOPejqqR+00H7GRfQegeP3tHJIFkEpiXHO/xKcG/3EIUXN7ZvQeAyGXb/287RCL15jejK23Gl8xQfIutLAHlMLpmtAG8PCcPlnD9dvJ+jqmzO0R5klZQhyny6YVFlIR17l8/lSOG8pTbTCNKzSt204aPY+mBoFuTQoUAhlUgTFyXFMdSJFCyxwtyylBxkP6S/npxKiuPvA2DulrxlqOaxgXRZGGm4xMefg1/rm8zRrSQWc0LLY8IPoqKF7j3piTCSo6k13Hnh3cia04EJoAwSMurKkAAZ66ElF/+hxuJw3CAbNVSYJz/yAge4WyQOfeeHs9zCJB9niupLnuQfmBSiqQJLGoDZ4hsYSa9vRsDPAJW3ekuFzsbPHtn17OWdWKPou8sU/yxG0CE6i8jHEdLKnPYYfKsyIjj7BiuTDbodcAfA78cLnj2AHjZau1TRj7Z5boZe/PfoLJEHUJxAe0Sj2aDzNDliiTbZMLeSRbM1WLY+HEBofORuOvbvf9H7ANcz5wnoF4L9qLRY/ec8q/x1q49tv+yJ6+Xap+KYIxxJRWdamq1nz+a/JaHzZmJVrr7ZqaYJmdC9N9O8zKt4u
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a kernel boots with a handover, kho_preserved_memory_reserve()
reserves each range of preserved memory in memblock, but it ignores
failures. If one happens, memory that a KHO user still expects to
restore can be released to the page allocator. This needs memblock to
fail to grow its reserved array, so it's unlikely. But if it does
happen, the result is bad enough to be worth handling.

Patch 3 makes the walk stop on such a failure, so that
kho_mem_retrieve() drops the handover and the boot carries on without
it. For that to be safe, reserve_mem_kho_revive() now reserves its own
region, and patches 1 and 2 make KHO keep treating the bootmem areas as
inherited after a failed handover.

From a quick check I did with one of the reservations forced to fail,
the kernel logs the failure and boots without the handover. The
reserve_mem region stays reserved, and a later KHO kexec out of that
kernel works.

This is based on the next branch of the liveupdate tree, as it needs
the CMA accounting from liveupdate-7.5 as well as 0e88c65680e2 ("kho:
don't release incoming bootmem areas when kho_init() fails") from
mainline, and only next has both.

v3:

- Check kho_in.bootmem_phys for the CMA accounting and in kho_init()'s
  error path as well, in a new patch 1
- Keep kho_in.bootmem_phys and kho_bootmem set when
  kho_memory_init_early() fails, and don't reserve new bootmem areas in
  that case (Pratyush)
- Retitle what was patch 1 and is now patch 2, as it's no longer only
  about kho_init()
- Reword the comments in kho_init() and reserve_mem_kho_revive()
  (Pratyush)
- Say in patch 3 what it takes for the reservation to fail (Mike)
- Show in patch 3 that the kernel still boots after a failed
  reservation, with a way to trigger one

v2:

- Drop the handover and carry on instead of panicking, with
  reserve_mem_kho_revive() reserving its own region (Mike)
- Stop kho_init() from releasing inherited bootmem areas after a failed
  retrieval, as a separate patch (Mike)

v2: https://lore.kernel.org/r/cover.1796126791.git.chris@chrisdown.name
v1: https://lore.kernel.org/r/avQUquBK6cO6tUUI@chrisdown.name

Chris Down (3):
  kho: don't use is_kho_boot() to check for inherited bootmem
  kho: leave inherited bootmem alone if the handover fails
  kho: drop the handover if preserved memory can't be reserved

 kernel/liveupdate/kho_core.c | 61 ++++++++++++++++++++++--------------
 mm/memblock.c                | 11 +++++++
 2 files changed, 49 insertions(+), 23 deletions(-)


base-commit: 13278f869c76f01ab1a6f6c694f718d9f487bd68
-- 
2.56.1


