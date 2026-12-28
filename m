Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3B857606A68A
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 07:02:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=btuuKNfh
Received: by kanga.kvack.org (Postfix)
	id C24446B00EF; Mon, 28 Dec 2026 02:02:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BD51E6B05B0; Mon, 28 Dec 2026 02:02:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B12EF6B05B2; Mon, 28 Dec 2026 02:02:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 93EBB6B00EF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 02:02:09 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 6D9DAC05C7
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 07:02:07 +0000 (UTC)
X-FDA: 85592497494.14.67E36C9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 9E996180006
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 07:02:05 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=btuuKNfh;
	spf=pass (imf06.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798441325;
	b=AEf0L/NWCDoyPi+sSp0xHkAhPqavSttqnfMtN/+m/qqbUmncWmqualdOdTu4ddvsByerHd
	aqvdI7eKgAcpfzQKsZeImtqsSBek7qqIsrHaiYJyNilQMooRJCxGGUJZ3PbEql23ZjN2yy
	Dbci18h7rAAFvkcdfhPuY7KNSezgzxw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798441325;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=U0TNDRm7n7wE1meoxTjE3CaIWffwgeT6HlHRy91Z2eA=;
	b=UQTdVDteyLfKT12SwQhpgQ2Bru0btfhjxowlUPTFeUTR7s5d+tlr6GhPHUVfWUW2iucWAK
	hBwogDTKH/oXJW6MhHLApuFpgf1dskyp7zeG8u350EfqA/NNJOM7AmgfQGae9xVGsmLl0G
	qkS5HnhsIpvROW7Y/0oPp+E4mBmwdXU=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=btuuKNfh;
	spf=pass (imf06.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B63B7406AB;
	Mon, 28 Dec 2026 07:02:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 696A91F000D9;
	Mon, 28 Dec 2026 07:02:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798441324;
	bh=U0TNDRm7n7wE1meoxTjE3CaIWffwgeT6HlHRy91Z2eA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=btuuKNfhdi5OF99K+hf/GGwbtRrLDGgZBhwCnusBNUVTj2G8fPiYNztwfoPJb9o5t
	 IoxE4jsxDKxKScs9P/kZLHPy8QTfgydvKS/XuE7bRBu65xeEq22iNUJP/zblYNeDnH
	 nvIDM0arEVZI41qvYRy4+OpYP/w4UVZzxGcmqddc=
Date: Sun, 27 Dec 2026 23:02:03 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
Cc: willy@infradead.org, nickolai@csail.mit.edu,
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] xarray: clear the parent slot before freeing the node
Message-Id: <20261227230203.c305e09df7eeb349dfe45552@linux-foundation.org>
In-Reply-To: <20261228063013.1878730-1-malhyuk97@gmail.com>
References: <20261228060024.1838944-1-malhyuk97@gmail.com>
	<20261228063013.1878730-1-malhyuk97@gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 9E996180006
X-Rspamd-Server: rspam03
X-Stat-Signature: 61jdq5yr1swpck6hy4fpmqmcb6ibw9sc
X-Spam-Status: No, score=-11.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798441325-164768
X-HE-Meta: U2FsdGVkX1+cfXow/Qoh/njJ/OOV2fMzTShhZwYVJKiZ4/3FLMg9es+yA0VGQMMZ02YmgQm0Bc+Radj6vbf0or2Vkd02do+FggkPe+GhUMFSUX+U1WIk9oYVA/WgZw70EkfLy6S+f9B4oyfnY6wVr4V6sIoqqhnPMrlK0Rxt/X5zFraO5Mi9I98i2fUwyCcHK4eMSqYpGCvH1ikrHE/gzcS8Av7YhwkBP6HWnPcNenIVGvaSArGJTKQRsJh1gE9vidkRVRI91comiQiPvbh38vL5c6RTgcQm/GhfYc2RVHbODvI2E+fvnT1LcGdBSL9uHV2ascBRUner7/fBJ+Ra2Peg4XjRcaPhJ16cTM5+L9ghV7E2oURLM1GHktwrgEU5x0dEWk+vqgu0OusAyrK7rrAE6PIywOD1mmzBS8yT0TSSI9Xqf2YUTL6yDAWDMH5RBPEBir6nT85eepktH5KRIvbD2U8vpVVdg4jjxiCf3ZlDzik4StiHUdEbAo6mX0QjIjPSfgehk7bNId/+O4uuAqfTWYzmtGt96NFGM6jvHz0Ixwe+jdB0RJEilSpDdQRkNHowEwoKivx/lcfa2COv/MAkS+DPeT5Wo9fVJrJYQJ0X/CHLsbByOhOxIted640GsNL1ZwaGqydSTE8vNmvVdhTSQJVLLnrKgtIl0ydo5WywHR67oqvnsTfghEZKYAtzNMcKnMHlBnlMHRwQFpFEe87pSFlDyccBwHRJz5OQLa7M5S+ToiNExHqWPR7ljQe6fE3nwkHjAOUt/k9F1JMz4mUNVikJL8ZQZy0Wz0XXk3YrctabX9joYBQhJiLQyTzIjekCl0wbxzMQQAktjvBCimeqtVsLwes7MnKQCnmA6pfRrHYKEIT3qOQDF51da+6SeJSzasqJ7CAaMaAKlD7hyHJC2pPQRjKzPe/pmzu671iIlAt85Izh8y/Q4xYIwiuWyJozy2jh/u1o0DSIz4W
 G9mzt6Hz
 5W6OACRcn71t1eCzHLHOSIgfMhaaW/8X8kfhYrHo77OvD8AVNYdNnuGXbphndHc8bluWC17EuH/4beod05URkwRotHICJd988HRrmtoqfnAkePZGt9emezxJaM5MMlZ2PU+2wA6F3ByVD+kn0aQY4Ezb/lV4UBBXytSiXDLXPZucqWu5iA+mfhj/861ruiwQjhqLv92N8uzSc8/YNVC3sx+NmTpMmhjpDHmV8HbHW4HGNllPnfFjHGw2OdgGPkO7vWE9cH5I/deCKYuYiefsVo/dbGApITaPDugacySMZ+DobzFidx0p1Os6tU9mXociUqHvDyEHsgldm167IP/9TsAVt9BA8YC3Ps7kpGR3XS/pmDRJmOQVxlKT+DT0Y831WX+DD6eku/A/Do7hDtKEgXWOAicOEya30rl9oWJ1ejrOYm4Ia3ha4lg+7+Nn403RNrbNKpD4JkYFm9OY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 28 Dec 2026 15:30:13 +0900 "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com> wrote:

> Hi Andrew,
> 
> Thank you for writing the test and for the detailed testing on 2/2.
> 
> I read the test in 1/2 and ran it on a79543c10b20 (gcc, with the ASAN
> and UBSAN flags of the suite). I added one printf for the counter:
> 
>   without the fix:     2 linked frees, check_free_unlinked() fails
>   leaf half only:      1, fails
>   root half only:      1, fails
>   with the fix:        0, all tests pass (SHIFT=3 and SHIFT=6)
> 
> For 1/2 and 2/2:
> 
> Tested-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>

Thanks.  Me too ;)

Where I ran out of gas was in figuring out the worst-case
userspace-visible runtime effects, which I always want to know when
recommending a cc:stable.

Trusty Sidekick tells me

: This can cause a kernel crash or cause an XArray lookup to return an
: entry belonging to an unrelated XArray, which the caller may then
: interpret as an object of the wrong type.
: 
: A kernel oops has been demonstrated while reading /proc/net/dev
: concurrently with network device removal, using artificial delays and
: controlled reuse of the freed node.  The frequency of occurrence
: under normal workloads is unknown.

Which is rather a no-brainer, even though it's super-hard to hit. 
I'll paste in the above and add the cc:stable.

