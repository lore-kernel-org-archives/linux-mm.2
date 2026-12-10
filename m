Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B069606A329
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 14:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c+uUtI8g
Received: by kanga.kvack.org (Postfix)
	id 89DF06B0875; Thu, 10 Dec 2026 09:50:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 84ECF6B0877; Thu, 10 Dec 2026 09:50:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7654A6B0878; Thu, 10 Dec 2026 09:50:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5923D6B0875
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:50:14 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 2E98580760
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:50:13 +0000 (UTC)
X-FDA: 85528358706.03.462E1C5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 70264A001A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:50:11 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c+uUtI8g;
	spf=pass (imf15.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796914211;
	b=1joY5yil8rj0qONdGkau1ATZ7iohsoxQykzXyYsAsJnyd+WhFF5tzLwUlcQtNXORXpl1qw
	cAw7xWKSeKenRLxduiEXkHRieY32BEYqjfMmJtKhXHzJ3nCB/WI4pt+5VXwETdJfOZAJ8/
	2qbnX+Y0rxGNW5n71xsDbuGeN1RszE0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796914211;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Z/vgsSIf8RfpN2deTMSOQ+z+rxY78guAwatENEQ9GEI=;
	b=dvzjZgHxcsKDXG+iGRfOZ+0XOsF/sKt6u2LU2/NtvbySjrDolAXEx6KgYbvyyb3Q8dI7lL
	K/5iZMyXq2kdktLMZedg+cZaibjQfIqPS3w1b44fNAo+56mvP39Cr+xzHafCUM8TJM0wKQ
	GVNH1fRfnXLUgykhocy8KXJc2EPGfWs=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c+uUtI8g;
	spf=pass (imf15.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 721FE62C98;
	Thu, 10 Dec 2026 14:50:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED63F1F00936;
	Thu, 10 Dec 2026 14:50:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914210;
	bh=Z/vgsSIf8RfpN2deTMSOQ+z+rxY78guAwatENEQ9GEI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c+uUtI8gOr2vPbPumeuoVhOoqpIUU3RZeHFJKY/Z+BUiIwk17IQ7Dju03gDc/j+O4
	 z6d42hie/FYRlkoKy1F81INC1bOVJVGqcTwmAJOC82Ft9bBta77yBEkbBz8an7snhb
	 +1AGOTftivDH/kuo7liyX0/WPnSRIjlx67AJUmhcoMO+MfBEowy1lBrl+40I66HmmO
	 GTsO4x9cxv7lgChOtiPo25eFBu5ZxTvAzzdhy+ul8Kvb4kdWODOG6fSgwW7p3lrdYD
	 1MDaQsyTJybx/aCYHMassRRfP0MhcvXde1oO2k1wgWHfXlz1FD2vL++OWY9UpAL7oo
	 KxZ+xNlqIMEog==
From: SJ Park <sj@kernel.org>
To: liujinlong176@163.com
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	liujinlong <liujinlong@kylinos.cn>
Subject: Re: [PATCH v2 2/2] damon/core: fix 32-bit overflow in region merge
Date: Thu, 10 Dec 2026 06:50:02 -0800
Message-ID: <20261210145003.62169-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210024934.1501204-3-liujinlong176@163.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: h6qsur6sa6zfuqb3x4dkeh99fg6m6ntg
X-Rspam-User:
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 70264A001A
X-Rspamd-Server: rspam01
X-HE-Tag: 1796914211-578816
X-HE-Meta: U2FsdGVkX1+bkmObLlomoON0aA1jmOrbejh/cXHA7GVRCrFNOQpCr01gK/s8PsQnVID7s3CP2VMax0NecSCC6t8WsyNg/hNMd03WdDaM84xCo7A9vY9+tZ0nGotUnHDG0LTuRpfQlX/bCL5hNrWmG6ufeQz5YOVFii3NIfs1XQBQokqVMs0XXZpD4vo4WDqIOxZkfmAvC+L7gMI4dyNIEGu9cW/oti0xCcSdclngdV67mjByTkEsnsgKdNsLRTacsTKnHN8abAPeBDm5GJOCeQf9/S4wqujltYLn0tWEE2aSpEGktTp8AGF+ZqcK0A9+ZgaHaDePo+g5dPqCpWeqLzm9AEK5fSc5d+J2Fip6pXT71Wzs3BwMgy7WEOQOrkz2kdqIWBrS3vcshIJ1MCFTPUnSGYUUsBuOSLN7Ya4MGhJGG2fZ1usR5oC0qWN2FH9Pu85qFLSy7tTrw2VZv4qexDnOH/U0HEKSfxszkWaGGUQUB3jCkQALL8e4qLsw7wvpEBy3BIP+ZXzAprTCs7tRCYXjgoh6vM1ZZO3WxrmqTu2ADQkEJjjfmFYEI/3tnPmHe2czGiAJ7rCp0WJDTskF9NTAiza68qm/N2LBaE8qFe0G/9LG1/9MIdHmKgkZIhr6jtAMlmxzdOvNVwZ4AGrxoIKV1VUf9W+PE1fApzWKFZ0aGFdqOY62/k3By6VzKEz22TlTzJs/7baqqOlRj8oKP4Mkw0kVBiU5eSAgV+zaBYQSbdbGNoi1Aq/XEv5iYZDi2Kt1+g3pBhTqOwkWaqo0bHbHG4SJ3dpxATGfx4YJlG+Uj8wBdT6PxEstbdANrbOD4vG7csGyai4YXm3at2GFuw0d3VdF4r3FqJAFj2rIkhNbI6BcM2eNX0Ew6x0S3yGH+OVLrOT7ixWDW/uGeRAR8H22XM45ShuLz0Yqgrbjr2NboK9GQzOA4M9PCKUiLDvM+ytTtqEEZVQ7+bD7Ia1
 NF4eU55c
 HvgxQzDgDV4I22a+J1afBjOOPFLn4ON6dhGtSdzHRmBrTdH0OfN+hAFtkIM8GOXcaJOVsN2EDB+kibH9wwymNUPdPVMZGTFDHWmS2RBAYSboGR72FMd+fdDvHI5mt2C5ZHoAX39IjzSvwEjR6nfp3dctIrBef7bH6VPYYdEb6zhY7xtkNzcdCgJvaNBAhsHrPR9GvX3DGwQ3wbsh97pEScLiAVRf8hfE1OAH2du3G6hPDCl/IsffM4fo+WIXuY4Y3a/PsFhOvLj2+N4ktzYLWrv6RE9DZ+2v1AZ0B4PK+3CFTLrPdKMUnXdLbRWIZBaXB8EInFO0u8HLCoscn63o+QNCkXSC76qeBLEuqn4g+h+3hZIJJFDs/XnEP/ns1PN3fjk/3YB+7LF1tr8S2ic/sjG+sMqDQmhxZdHpMvHxnjTozQ+hFwlnpAPaEvfRFOKGpXTv/Ix5vOTPETdY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 10:49:34 +0800 liujinlong176@163.com wrote:

> From: liujinlong <liujinlong@kylinos.cn>
> 
> damon_merge_two_regions() computes size-weighted averages of
> nr_accesses, age, and probe_hits when merging two adjacent regions.
> The multiplications are done in unsigned long, which is 32 bits on
> 32-bit architectures.  With default monitoring parameters and 2 GB of
> monitored memory, the age multiplication overflows after about 2
> seconds of monitoring, since each region can be up to ~200 MB and age
> increments every 100 ms.  The probe_hits multiplication overflows with
> regions as small as 17 MB when probe_hits is at its maximum of 255.
> 
> The overflow produces incorrect weighted averages, corrupting the
> access frequency and age information that DAMOS schemes rely on for
> deciding which memory regions to target.
> 
> Use div64_u64 with u64 intermediates for all three calculations.
> 
> Fixes: b9a6ac4e4ede ("mm/damon: adaptively adjust regions")
> Fixes: fda504fade7f ("mm/damon/core: account age of target regions")
> Fixes: 57c6332f2548 ("mm/damon/core: introduce damon_region->probe_hits")

Seems this patch is fixing multiple bugs.  Could you please split this for each
bug?

Also, as Enze Li mentioned, could you make this based on latest mm-new?


Thanks,
SJ

[...]

