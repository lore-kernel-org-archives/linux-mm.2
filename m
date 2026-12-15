Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6AA2C606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 19:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NpzZx+r2
Received: by kanga.kvack.org (Postfix)
	id 927A56B05B1; Tue, 15 Dec 2026 14:44:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8D8866B05B9; Tue, 15 Dec 2026 14:44:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7EE676B05BA; Tue, 15 Dec 2026 14:44:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6362B6B05B1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:44:04 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 7255D1605C0
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:44:03 +0000 (UTC)
X-FDA: 85547243166.15.001E51C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id C79DF80005
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:44:01 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NpzZx+r2;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797363841;
	b=Lv4b7Y3Fv0T7+71gO3U14EjnyIZcU6F+0ELI5kdydWB1aW+xBBDGjCI1jCjnId86kn4buO
	qhw4fQEJAxauhFb9DEOVDIPTCQwCQ3LCOkGRIpLyBK4D6vu8865AdP6lfR904Hfumuw7qK
	Lj1ySSeU8h9p0MuH2HDWJrOoWJeWYF4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797363841;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=04ztfIvepAoVHnCQNqX1l1g3D9iiYwd4EHRAwNI8k8Y=;
	b=HBre80pibwAjQ0ycVg7Atvy5M73DOas4da+H0QNXwEWDDxnByjh1dbW9E5Kx9EudpBItmO
	yEJNzfhXUGVkyHC0W10DAOlpqRkrEKDCasKQhKNVmOL6+ibcmL1S9yl4k3K+zViZgRhEtx
	0tvojSTNTLrwyGcXUHJrqiQIggtDTPc=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NpzZx+r2;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3B11C611A8;
	Tue, 15 Dec 2026 19:44:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B75371F00936;
	Tue, 15 Dec 2026 19:44:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363840;
	bh=04ztfIvepAoVHnCQNqX1l1g3D9iiYwd4EHRAwNI8k8Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NpzZx+r22ppsZron4P73MHIFIrIY0twPMcdYmE6MP2sqR+mNCNGgOYTxSRR2Prbn4
	 N7dW6jqh085e0gVqF4QyLKjq5UNZPy8fvO3SHCo1zQ0b7kZCH6n24ro4oaMTa9yl/+
	 ZYO9gSamy9uhD0fEczqhono9B4SehiZwF9o+HBVI1uKdn+UBQ+x4CNCIDVlLKL8+SU
	 /exEWVesUp6os8R2FgJYBntGKEpBWkNte3aXev8GCuqvBZMxTKXWKvU6W4KoxDw1RF
	 MPa4IK84rI3W266kKlWkLv/O+r7OnPsZa6YtorMWmgTn1DkLDMe5K3dehaunIveolr
	 yl15Wff0vp8Bg==
Message-ID: <sashiko-outbox-271367@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] mm: kmemleak: Keep full physical address for
 OBJECT_PHYS objects
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Wiehler" <stefan.wiehler@nokia.com>, "Catalin Marinas" <catalin.marinas@arm.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Patrick Wang" <patrick.wang.shcn@gmail.com>
Cc: linux-mm@kvack.org
In-Reply-To: <20261215153650.3108345-1-stefan.wiehler@nokia.com>
References: <20261215153650.3108345-1-stefan.wiehler@nokia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 19:44:00 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: C79DF80005
X-Stat-Signature: hdf1zxysgciqz1hb1c6sciu5b8enbq5a
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797363841-836806
X-HE-Meta: U2FsdGVkX18dz3ODUms7ZTK8ko0dqf5uvmpSI/srai8tB8WJe+FIPD7a0JmmdtNGKKQb4cc7qXivO8lKHZU6gCCtsgZbXzo6KTCNCxZwOTuh9yCvAUzIaP/iggu1EyKLLu6Q1zemC/YnV0/PnlS7tXgn9l5I2GfSl8MxVxgQ33HTdFhRlWw8R2Kczh10tpLHLJWe+2wKxOTzDum+zF9bmqY8Q98BR+NtjvFlvhnDhINgoE+igV1op6VfDUopm0XXnY/UizbPSm/Pf+DhgQyO7LAn1Ms0aFqmcbdQcaawq7+XyYD0DVfEOgyGF58QnneSzEbmozj0CrVL3JV93fW5dRqZooFQfsb+Z1hNYnOnLgdE91xuXr1UxluUy+PxIq6Ro8t9y3MMHFjAzL2Ftqlq3rOB+e8ebyMMLclcbrQMLFNDZAXiG8JcLh+jb/6hbXZjdEC4GJY2SUbx92OZgzKpVKyYJ6cK5cXVUOG1L5ISjYPdcpwi0QFxiltfJqTVEHjwUr9ARBaR/S6sRioP+s4IKv3tSvEaPUO4ipmKswrXU4j1hXJTdxj3g1VHErpElAVMQM073yJ2I2+PCB9pI1xdkYC45B4TSfp3QVHje1w/RGAM3Qcum5Gv2j8s+Jpi91sA1if+6aX2FxucCS4VHQg3PX0/wM9WVBZIZ2dxYKRWH4cEJUAnmNGJrmwyD8F3+IqFODaQh57qVSgtQYUzhuzjNza0scdQm75us1BYSth1WE9Ditwrh7ZI6CDhm++AlIM8D58mJni++dR4etgtBALtMFE/klK6GPsZ216DNzLoIAfYGzApxconHWMQX49oJLr0E4JtCVOgqiIMlbG8pq7CFejBtj4TsOO+gDIzmmfdH0bVr5gUHIgoUk1thNTGJFlw6cQSELrbFlaW1htsEMHnFo4+XLJl8paB0hhbtIdBOUkPe1cvB3RUaWsFzdZt3oulQ64JMEKS8fpcAzrZtZI
 CJvUhOna
 /nZ0eOCijOkNTenard1W7Pb6Ps2TrGDtlMp3RMHO+MvUlDv8HCQM+3TWd4kizSt4pD9rxWUED4BkLa10X/zfQtRSz1WHP4FFojFqqeSHfO8azNebJBtSebSJo7SWZrDrQosnyXSBToD4g3th8H4rawEUl8s5WYUtV1tJOpvObNigUtq280hq5LZ8l/KM0VTqmCkUDkV7CeKTw0EHTIpkbEnj1J1DwLUpLGM6imcKLh0BZYC35u3UnmWhSL1avLY4RN40uM/eHH1rPXHj7MEIpLC+wr0HhxSVM/UtwH4sUBampR69zH9eycn6YcmYY+STx9q5mBTSY7R9iWiyeaSlYskPyClJqE6Udgfhx3Nte0foHHtDOP3OovSFkkVW8Y384MOgbCGTAUrSqh1TDLOuix5at7zNnhPx0uE6DkK5HxXS39+ZrQs+QZkHVsoLnCOLXf07X/4zDRMAVUduz7lN+hONgoCM2QdCCcFc+axZYBLlIV2u8t1WNzb4qW6BqVAg5JqkEkk/sOLBGWlX+KrJvNdgrlCGzYUrBmqDMTErEJGRNSDXvIzrY9WzTk+lTgF09AvEPHWNNURGcHp+X8EaDt6aGZo4+iwLVb8gMSv7jimetqP0+F+aOOnEHIET3JXX1rFo7apyFKyjzeEKo4LaHfPLmMQ89u11gauXEzl/4/IZnmAFvYUXFp/UcwlExxScEscj0Ob2/5lhdVHNHH700uy9OpEXPb7CdeGT1oSsw8PSQiG+LPEdv1L0dS1IZ1gAGPMzh7X6Uf02X0r0mageJRxJf1Bn0699HPwB9K6ABkRK3UaPCT0DbAH4Nk9YVgcZzsC8v5lBa9JN8kVduFIuKggnfFaqxR5cQmynhkP3wH+zUAG/p/3/WZ00npc27SsiJk2p4nwnVXCxhrb8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: commit message contradicts diff on print-site address casts
--

commit 254b87418dad64d0160963e76071c8676c00de00
Author: Stefan Wiehler <stefan.wiehler@nokia.com>

mm: kmemleak: Keep full physical address for OBJECT_PHYS objects

This commit stores kmemleak object addresses in a phys_addr_t-backed
kmemleak_addr_t so physical addresses above 4GB are not truncated on
32-bit kernels with 64-bit phys_addr_t.

> Virtual addresses are still untagged and cast to
> unsigned long where they are dereferenced or printed.

[Severity: Low]
Is the "or printed" part accurate?  In __print_unreferenced(),
dump_object_info(), and the other updated print sites, addresses are cast
to unsigned long long and formatted with %llx without untagging or
casting to unsigned long.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215153650.3108=
345-1-stefan.wiehler@nokia.com?part=3D1

