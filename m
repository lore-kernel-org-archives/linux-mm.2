Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C098D606A333
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 14:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UatSgcpd
Received: by kanga.kvack.org (Postfix)
	id B4BAB6B05B2; Wed, 23 Dec 2026 09:36:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AFC576B05B4; Wed, 23 Dec 2026 09:36:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9EAA06B05B5; Wed, 23 Dec 2026 09:36:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7637B6B05B2
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 09:36:59 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 0246640749
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 14:36:58 +0000 (UTC)
X-FDA: 85575499758.28.3C76CD5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id E7C2F4000F
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 14:36:56 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UatSgcpd;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of devnull+daejun7.park.samsung.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+daejun7.park.samsung.com@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798036617;
	b=2LURGaAFxKDdQjrVym5cJcoXPXuhIsNoRHyzw5KjGsY/lxZh/l6Je23GjmW5DksA+qRBeL
	6Aqy/oa28l5FDEG1WQEEga6TNk2V/5NsXI1wcrRnf7un6EvVFJmfU8nfwcLKsQblRyHpZ1
	zXXL9txQv4z0Mka8SDtlRgtfkCBT0uE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798036617;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=q+k/PS3dHW809iNXytvm2jxCwUQSJ3SV1Pv3UpoGgsc=;
	b=sm6WNID4hnPPWcZJkrZrA9eyd9wE02aBQZRNRH0cLY3ZIg9Q2yRylRrmq6sDH1l8Txaa3l
	YOhipMHCHlGHSK0OugZ1pnWnrW74vW1dj+aa0U6r4zzHuR1S5hD+meR1euopV9vhJyiF0A
	Ieg/Xy1BDRp/LTq7LSy+ptZQYALkLFA=
ARC-Authentication-Results: i=2;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UatSgcpd;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of devnull+daejun7.park.samsung.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+daejun7.park.samsung.com@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6DE6462082;
	Wed, 23 Dec 2026 14:36:55 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798036615;
	b=icTeihBAFIf/5BOG7KEweydEctYOEHlNIM2miOpFe1hQgmFvs48z7C0QfD7VEFf1CxQO
	 O9Qs9ox6Kz9ui8OyD20L/CSlxRQeDjk5ST0yF5f5c+Uzc4WF2aNh/1InekCFysnXpQYCN
	 eqaqZCO3+wnOK74de1EWQq5N3vLe1D2gVy3uVikIVECX8LW+W4xTU3+3ht+4ana5G0LgS
	 R4qm04BhBq9Qu/ceA0m2T+s9XsR+NHnNuUk7bSX/ff68yHvZ8qLEiBL6nT6ZvBY6vsuhr
	 Pe43C5tKDDhFmwS4sWaC2E34AoVnRo4mhseRf3qmvW/QeaVsWNZjOiq+NZa+pccGqOQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798036615;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=q+k/PS3dHW809iNXytvm2jxCwUQSJ3SV1Pv3UpoGgsc=;
	b=xF6s9m7hyfS9Z0vyICQ/GnrSu3dhIQuYBDhhziulHcSnTAEkK63b1LRQvOrZCk6W65hp
	 miz1978Gnxz7vgZTBKugvb8EgL+d2BDP5Z9bZjdyAoJk7Ai3GLO6ToKuZ6/HokyN8jtmK
	 E+uundg8K0Alky5xP/GrDsALxKLhGPpk+tXdC2Dffb5fUhXPtckSTIFYGqFYXV37meBdS
	 UxnU79xV/TvF16BqvGTUSopHH3w/NZgvse4t5vTsSudpfnAdYqEUP6adOP+nw68zbwETa
	 Xy30ii/RavnYIOYb5kFwc7HocLMwgVBX7CHM148kURhb8dp88LZTUqnc4DDg6npbSPQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8BE131F000E7;
	Wed, 23 Dec 2026 14:36:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798036615;
	bh=q+k/PS3dHW809iNXytvm2jxCwUQSJ3SV1Pv3UpoGgsc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=UatSgcpdpr2tKNf2QToDfHCDIUaF20wOe7mPH01X+RdOWwv/GRyql0SWScuOneyjN
	 FJzY7h6JVooRMEcFRum9jG7Rx7pqY6BOkPNg3mv6GL87eKzFFTQeGwgmUfgWAyFLI6
	 u1uYMsvDZnJ0k/04QeVTB04Wpp+fjhMyjPhNbbVBf3w4jiOQaSjzu1yJzSTqjTxQjr
	 XtraLAMPnuvit5eO9JdfnvHaOMWOh/1rx9FovPqgYPfIj04KMKa58txZ6efhYm6q7+
	 7+ogMnBbN7sao+Z6R9043lACz6eEEsM3U6qHicWOKSWTfBzEBYgbFOK0z5FrMXvvTM
	 SpLQ7/hjKbTBQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DE17457006;
	Wed, 23 Dec 2026 14:36:53 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Subject: [PATCH 0/2] mm: zswap: stop usage from growing far past
 memory.zswap.max
Date: Wed, 23 Dec 2026 23:36:53 +0900
Message-Id: <20261223-zswap-max-recheck-v1-0-4303ee403756@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAIXcK2sC/x3MSwqAMAwA0atI1gZMKgpeRVzUGjWIH1rQonh3i
 8u3mHkgiFcJ0GQPeDk16L4lUJ6Bm+02CeqQDFxwRcwG73DZA1cb0YubxS1YjyX1RGxM5SB1h5d
 R4/9su/f9ANY8d+djAAAA
To: Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
 Nhat Pham <nphamcs@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-mm@kvack.org, cgroups@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Joanne Koong <joannelkoong@gmail.com>, 
 =?utf-8?q?Tom=C3=A1s_Senart?= <ts@perfloop.ai>, 
 Hao Jia <jiahao.kernel@gmail.com>, 
 "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, pdaejun@gmail.com, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798036613; l=941;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=mPjL1/tgvbwEgj1Por37tmyG+Bf3Gi4zQtjYJf8v0e4=;
 b=mELspb4+ssdaPH3NWReLVSuDH3buLPPvCZiYQFU7gaGzq5uRFriaK1tFvO4ry9hsQBy9eIyl5
 W/xIWVggy7lDcQ+qBWs9bAa605pcWPfsp+Q2Vvu/6AMt7NQaQyw37UD
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
X-Stat-Signature: wpzg3n611x7fz1kmfbqq5g3kxan6rb5h
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: E7C2F4000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1798036616-231655
X-HE-Meta: U2FsdGVkX1+bEA8BtBsVqPxVmGJKpT3kREFGfRj+LTfDI3IfwFbVzZNkQ5vRX/gJer/w2tamIhpU6VVKinfMSGQ5Oan90LpaqD+OaGpicBiDjupOX9dmzAv1CG6F/2PIS9HUAiVdMeOe9PyvxL72jmJvkyafi9sBcJtEXCHCU2WYS+ZiIFp8Hbx7m2GraAUNI0qyN/U7Wd2K5ZoPPbV/e1CtVW9+1dwOF4QqkT99QjizVCFEyh9EJ2+Zl/GP7PBD9g4n/6f4kWLgPIja4AGR3s6RzXKwD95Ovt09pY8nZXOB18RmIz0+DUjzFODZYWaM8N6+owCYdr+zlq2NssQvEZgSb7t4Vs06DdPvCo5KBCtegbDqAtjp8+2/t5ynB13w0KsyjN6B5oJLXZq49dy5fImvvdUl/GSbXnUDI7owoZzIc+qBkzckGE+uTrHy1aKaHJYoh1xm6ZC/oA8QIsNKfcvKyfCBI+mjvyzwfMZ1WVBK8xs5MPEmXMFJ/aPDMcinKJhuctt4X/nh+xEQRwF1ZhlFw6o1TOykqEgBdToMkC78nNfT6DFhFVgEoeMvrWJfVTNhPMQUsE1VXQ6PmK2b1/Ns/KvRMF4PF/e7SeVJmoCly9KniD/eMHqR2xtwMIlkjSv2a1PxjFc3W/G7mMfyLrO4W0Ezjo3iDbCmFzTBZfbN+HA62cY1B/QinQlyb7AP0gUXEVoTeuG86GLsdeY+2/ShEl8gDrZ/B+soCdiEnezxS66muIfpSPjl8E9jVl4QWqzAlsUjKJKYAu90buzkL7LmCChoLpTsWqBFBQjXmYZlvpr2nl+CrtzpiXRYt6wGdGOhL1qDJkEUJ2rLSnQ5A9C5dmwsMhiibmmPxwiWUtgXDrZCQNARk7fgQMwLKQPY7ta5QGP/M+1qrymELk7A/oV7Ardt6aI7YyhqYcrUk8T2xiqXYzI9tGNge1ovzFgx4BiPBw50hcE2pFt1yuJ
 Bof018o5
 tlxblaZVeUeG5xhbs64CBh7q43r8fPk6SLDiN8VytHdUDz4fFOa0ui1F61pmhp6i+tJA7HQsGfCOrO3UdjbLJiYF7EbCNvuYiN90Tyo327NzImOoxSM9DBqssdbYAa2276Up0ARX1qevAgUf6GzEP8N4doMn8mzQdbVis4947md1BvaubLIWHoneb5ycrjbb5OsoO79kEh1mK0xnWMXdkqxEuspSEBGcoAwYWIBuyehLAS4ZgoQ3ZbuyiXjqQrXdOtiIfpxxyRwFs7a/BOGlrwkUDqk+MrraSd70snW/8HM2SqmfI87LR1BvsXjD4mqwd75dsHDHQK8/2SLRATlaUdF+jmkuyzDcxpAjTJbbS4s/FLKwGUpbTZptqIU/WCZHueIRW4BOBqgSsoxDJ9345BPvKuy/OmFFBByXV1mKGcEvph/dz/74lSryEm62AZylYRza6iNkRWvT8uqJ+HjEEpYWY3ShgYnGvh3VzgHYLkktEB9AZLLN/i153/vdCF9EC/J3+wmsGAbUgzhkBTUoXmEPTcdAwfphXqBk8rfmDem5127JqjFoVE71UoQIMvPry3qci0k3Yd8XvKG6KXE9p8qYSPJPeXJbjkzrsfL/Ippj8qQLP3vXP7JXaKSGpI1zMqiF2KsgNHWfy6pIk+Df2PthBOnfiQx9Vi+X91Tk6akgiu7Dtt+47WiS9aIDHsFdvkG3ZAuljbooqlV+s5eXbU29Cl60wCvKX0EdHL53b3qF7J01dq4bIPqERuQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mostly with large folios, zswap usage can grow far past
memory.zswap.max. Patch 1 fixes that and patch 2 adds a test.

In 220 runs of test_zswap per kernel, with the zswap shrinker off, the
new test failed 219 times without patch 1 and passed 219 times with it.
In the remaining run on each kernel, the program was OOM killed in
test_no_invasive_cgroup_shrink, which puts the program itself under a
memory.max of 2M.

---
Daejun Park (2):
      mm: zswap: check memory.zswap.max again after writeback
      selftests/cgroup: test memory.zswap.max with THP swapout

 mm/zswap.c                                  |   2 +-
 tools/testing/selftests/cgroup/test_zswap.c | 134 ++++++++++++++++++++++++++++
 2 files changed, 135 insertions(+), 1 deletion(-)
---
base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
change-id: 20261223-zswap-max-recheck-7f41b112336c

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>



