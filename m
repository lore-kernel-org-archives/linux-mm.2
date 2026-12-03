Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4FA08606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 01:26:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=SyVHzrGx
Received: by kanga.kvack.org (Postfix)
	id 650BE6B05C5; Wed,  2 Dec 2026 20:26:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6006C6B05C6; Wed,  2 Dec 2026 20:26:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4F0356B05C7; Wed,  2 Dec 2026 20:26:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2F3176B05C5
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:26:04 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 394FC1C3D4C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:26:03 +0000 (UTC)
X-FDA: 85500930606.10.B96D5C3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id B9681140005
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:26:01 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=SyVHzrGx;
	dmarc=none;
	spf=pass (imf09.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796261161;
	b=gshxcUAqCXuPOfBeqjwPzuRjQTsWmt8AP6yEdq+mc4ctktnqu9fi42CeF+FbZZF/gGTqJH
	VWHfnhsV6jak5wMQXkqqNGjyEVZztLroB/68R4WuQtWskUBC4/7MSy6xc/MvkBkyiNBJte
	UBG/C65ntDaWjKEZCosPeP96nlZ1ZRo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796261161;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=1X1hnXO9VvoW/FDT/N3wLOEFWoM+pFZ0odC9/aEDKbY=;
	b=eqcdJjcY/6Yn52v31h/nke2WZQ/dQTBhAzjGsP8NGaf8tqeDcL9XKYGWignwY9Yqt9m4yE
	FV82Km2CEZDdo2JwYELdrrOkowxI8h6mHHneLTU6JLrbn3wSrjbJPivPIgfN3jgToHHqsL
	wbVHRquPnCJGIKrv+Im1gpdHOFhVqu0=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=SyVHzrGx;
	dmarc=none;
	spf=pass (imf09.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A2C0060DB5;
	Thu,  3 Dec 2026 01:26:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F74B1F000C1;
	Thu,  3 Dec 2026 01:26:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796261160;
	bh=1X1hnXO9VvoW/FDT/N3wLOEFWoM+pFZ0odC9/aEDKbY=;
	h=Date:To:Cc:From:Subject;
	b=SyVHzrGxE4xtMKWYTAbG5PTQkm7NvgcHRPZuOveSzKAp6R0DnMUYaeGqZGMk0t7bs
	 iCsFbOwyAIfwSbGi64xJDe97qxO9w8VLBuA+6C/3qEUrdRebqQZDDvbdlW85uXKGE5
	 vJ9wPE7FqQ4l/tnpyw23ff8lSSTxw4odAEATot5E=
Date: Wed, 02 Dec 2026 17:25:59 -0800
To: Matthew Wilcox <willy@infradead.org>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>,
 Qian Xiao <heyheyco@gmail.com>, stable@vger.kernel.org
From: Andrew Morton <akpm@linux-foundation.org>
Message-Id: <b0bf98a720f546f69ae25ce7a9ebf702.0@linux-foundation.org>
Subject: [PATCH 0/3] xarray: fix marked iterator index after multi-index entries
X-Rspam-User:
X-Stat-Signature: mm55oek5mpc4ha9tghesi7bqwmcm7mxr
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: B9681140005
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796261161-11011
X-HE-Meta: U2FsdGVkX19xofsHdkFMV2h4v82ecLL6niX6+XQidtGOJ1Ju14gsh+7upjpcoKjQejHNMtsD3+wzm5wh+A0zcqycvMs3eds845d6Pw3k+h+FJnUmriklQEZ/aPnZ8Hos/w6ApCX1Eh/wTCMgzAVFatyvgn7lA6EWS/VIvhlN3Xjt08kT3Z2h7yVd5s2oeMRZADd/UxP66knvoIDvPJlXrrmPK3sRJFkgPoGSk2GDWYiQxtqs08Ydz/cvDXEb+fk5KZYINKfYcaZRTYwlvidzXISpuC/iKSYFedy/Zxe/qqc9VXuAhEXnuqfbmfWnx/OVezqIk/1qiqM2+/fkTdsnuRxSug8XX0z+uHuHFmrXaiKsn6gHXeTxiAAtshNYs9r5CSDgaDySJcX28VywbE0ZKg5PxNosS7I2oRWKJWhmZBHHlWsf0Hv1HpEFc75yKbcflGhcFK3xcVQInaPufUHa2u9b+AW7FpgOtJ7tIVwTrKBhNFkxQTaLBhHPJ+NPhjxhmVsNJFIAFJ06MmfvSxyzBDO339AlGIJH7ercBsA8UOs6NUGNc3myDNPsbhD3oTvKCMeZsZE8dbFxF+IeNLWSZRbFB3DhDi2Qpv4mHVGKUrfXvXJuvpv6iG/3r59LBqEz0aufNsExoKr4f6z6rqwBDvv8WvP80urfsb0kqc1BJaxBu66khWqTwWLan6lP2iMRP+AsPaDmRzj717LerozHwgCpAGVKiWM76cABhI8UG7ctL//piBWPVLC35q8Z9smBT3/+Cy0LoOSCOW3svRadoUfSQzs1lvjW1ONElxLN3pxzHUJJl3GgI0b4RC3dsDXuzY9pns/RVW59zpkGKT2Ud2o+VMp2TysyyKfOnFakRohEQ4EGoTFpa0dHKQaEoE5GuSxygLonVvY2uJdxqVBXUL5+Zf4IlFgJ3mi86Sv4nqIZDtgX8dJRWvWfT83OK6UNYviTZQyOGMufSxEQHXQ
 G8JT4Ceo
 7MnDVmBHhJjsDqv558aggPTs24vVBvTAaRd3Tbe+bUuawPf+kU/fj0kGpIapZJs60SrL6I1sTNbCwllbAQUbQh0ZdrVewxt79Vevp1LeiXX1GCmU+fBftAM4QAqoMmzNOa0h/CszLOPmLXdI3/58MRaNXEPWm4V26RSWlDAjImhpUSZ+YC+3VvT33GAT/kJ5N9ccLFV9jtYicO9OriI+0MrMQ0wtKfNSk5D0Vb+Pq3yiw8xWgDNaAI+5eMxbVKBbW2wyI36CmjYUnBe6o45P3W0WkLbMhy7k2Z9H9lASEmtp+9ntd5BO+aDt+0kmkNeS7kJtTDBowAE1/KWSuKUDpindPttCgXz9nV9alY3OuoST+/ytilg5g36LoXDWtu3jakSD1OaHwTh/gmNjZxpdj8KnuPWGrQ4odgbQEDbOypjCZ6c8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

A marked XArray lookup can move its index backwards when the search starts
in a multi-index entry.  A later search can use an offset that no longer
agrees with the index and return an entry already passed.

Add tests for lookup, splitting, pausing and advancing across marked
multi-index entries.  Then apply Qian Xiao's iterator fix and prevent a
concurrent sibling store from sending an advancing search backwards.

Qian Xiao (2):
  lib/test_xarray: check marked iteration across multi-index entries
  xarray: fix index jumping backwards in xas_find_marked()

Andrew Morton (1):
  xarray: keep advancing after a concurrent sibling store

 include/linux/xarray.h |   3 +-
 lib/test_xarray.c      | 165 ++++++++++++++++++++++++++++++++++++++++++++
 lib/xarray.c           |  28 ++++++--
 3 files changed, 189 insertions(+), 7 deletions(-)

