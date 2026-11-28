Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D3B1C606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 19:34:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=LK6yINZ8
Received: by kanga.kvack.org (Postfix)
	id 6EE196B05B2; Sat, 28 Nov 2026 14:34:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 69ECE6B05B3; Sat, 28 Nov 2026 14:34:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5B5846B05B4; Sat, 28 Nov 2026 14:34:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 371E66B05B2
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 14:34:04 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id AECD6140726
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:34:03 +0000 (UTC)
X-FDA: 85485528366.01.D86673B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id E873D160003
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:34:01 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=LK6yINZ8;
	spf=pass (imf08.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795894442;
	b=D+1h9cL2q8jndT2bjHZXsYyj/Y8Tl9+XjpMb5Cwk6hxVykRBnA0QheCCs/AZka2c9N4jzI
	aKRp43vlebfqpOfzBHqhlAjNVjiLkZ24C7qeu9lcDafa9/118d0/kS406J04pUQUSBpDaO
	PKHqO5X8yJmlkiaOdkaUYRBVpsILnYc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795894442;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WUb0G6rO4UkvcvDTmP7ryxSR1FuYKWgugsGQzM6GTtc=;
	b=5xrS3+1qrtB7m7dTt9sn9ynZB0iaOSIiPKtoK8e6SZEwsFpcMH2oPcNt0s7d3uuX3pKRlW
	Jo+P8v/TDlEdzwaqp5eGRN7mKwZ3NtFUyGRlA/baPU2xOnc0sf5kDv1mkIV5pFw8ARnnfE
	T8V8ohOPVfCxnV53Q7RbwExalVagK7g=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=LK6yINZ8;
	spf=pass (imf08.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6AA0B405CD;
	Sat, 28 Nov 2026 19:34:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5AA51F000C1;
	Sat, 28 Nov 2026 19:33:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1795894440;
	bh=WUb0G6rO4UkvcvDTmP7ryxSR1FuYKWgugsGQzM6GTtc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=LK6yINZ8hIFuNqX8x0ij5M6YFKARUYyKoeVpBy/Qj4OjKcnebhEyv3jXLWvsGVZmX
	 TeUVNq5yCI7SoBnYR8eXm2hhl7e/BOeelFlrYfRPmFJPc+d3hSvWVybyi0P3gMj288
	 wLEkNEpUkdg3FtMTCnzuJJLHg0ipl2J68qMG1vDM=
Date: Sat, 28 Nov 2026 11:33:59 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Yifan Feng <evanfengff@gmail.com>
Cc: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Greg Thelen
 <gthelen@google.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tmpfs: reset the memory policy on remount with
 mpol=default
Message-Id: <20261128113359.b00a515c68fed161efb7fc37@linux-foundation.org>
In-Reply-To: <20261128190302.24895-1-evanfengff@gmail.com>
References: <20261127230015.30733-1-evanfengff@gmail.com>
	<20261127161049.aa45a628196a82f90021b0f0@linux-foundation.org>
	<20261128190302.24895-1-evanfengff@gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: E873D160003
X-Rspam-User:
X-Stat-Signature: wdofp6uqiespu1wtabq33eziexkfoqth
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795894441-470983
X-HE-Meta: U2FsdGVkX18vsuij4GKpA3wMeN2Bx3Gsph7EGX/vwLWNxoZVWsbavwxBpi7//f6TC0EGEofnAmz7Ukw9LKmFKDnSqDsJCnKFC2pU0c509xyYcXHNWzR7heR0BtYoPajbfDNLy5KjnF+FbSCRlLTvDM1xWls7k2O2VkkFSjchldm7k1PV/dc8yVTdIscddMpo5OlUR9rUWi/FsCLlVloGEWenOR8G1oDZaxtdlSWd2vADvF20ylRjh8/cyu2sJiCPOWntax+OEERsjbQf7pxnI1S2/6v3zprT8gY/+NwyuTeg2C2htm8tKl4I34Pnvq5FDHv3Km/mLGD6sQGCWkm39YNQAhdIf4QyiB+ZwMqWi2d+m5Pk4JpCLN1pG62jNn552t7zXsap0sXGbtemBYMveO7gi3E08ySOATTKwEQb2fYXGXapEl0Zpdhw6I7lGV4mnX4T/fqfUdk/kkEm5tym2XZtCptBEpYKxL1yAzXNpsKV5s8vOZAfWSqbnX0Bj0eOMGw0LiStzyrSxQIPBaPMVDk1icDxrPnp9diyV4W1g+4LzD1kTchegJ/MRGPgEaYJCzz5oIOgAeCTmgG2d1r0/0m0hOuqvXzi9MfMXGhELlmrxasdVht78FUVyLrniF8KU0su5xnZyz1fZkUu4QC1EZLCyFoaVBz5r93I7GWLPOvO5y+huER0wg3815rvcWsYPvtVfYvIKOyaF/zb8ndmMVHaEduB+5Iu4FnSyzqZEbIjqFAXTjwBpzysNZlNxtWi+mGzPZcpyyDO0Qn3o94TMCQ3nhi09xE62c2qc0h+zVSBUCem0sbZ8vV1s8GAxGw/l0rOhH4mAtNeXWFHR7T0axney7nDRTkd3H6Wk9l5ClFr0letDg5VgWSMLipRtAeDA/NkcjVMhmfZXyNRN0UcHb0WtVUMIkYVXuCCs+n3ELzLIhOZVeX2Qw4B7tVMuaZv6q9yVWdMCLk/ljWSqAc
 4RssAzjL
 Glhh9LoXBGXO/B31nzXhN+Wn4KBNvpC53quSeWGdeLo93dK5aDpzg9+BOez0IpNWKZk0MxJsXVq0YHc42IqTxG28jReKUAt0W3eDb57tKlNkHF4QCFnEfWgxbwxpLmcYNLVFSkfsd8trxaxl9QDSBFzTpzd8nBBd7gVE9p5ahW8e/HLTesCkwmrPcUBOTHwzj0quJSunTehbUeSfxKlxpD1xQ9kz8VUjOPPW0oOpoQmUbR6rGS44bTOrcd33aTiUcY6L10QqwQ8g71Y75b4LLP6CxMt8Ua5ChKACzI1uXLF5C768DRdS/l//jT0MlWG5nnM0hNznBCmI/t6BeVRQlfD5YKsOMDcwR9QApOZfP2pvc8584x7xANulkpiZioNdmIYwRYoys14BrpQ+JH5HEEK4fuBx3RJer8yYnvWcSR84n/t4iEx4N9PBi9rN4h20ztQQ1XYxYMyenM6/elMMx8D50jRH+0F/sJj7O
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 28 Nov 2026 11:03:02 -0800 Yifan Feng <evanfengff@gmail.com> wrote:

> > hp2:/usr/src/mm> egrep -r "mempolicy|mpol" tools/testing/selftests/mm
> 
> I can write a selftest for the tmpfs mpol= option if that is welcome.

That sounds useful, thanks!

