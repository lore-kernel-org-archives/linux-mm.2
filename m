Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 459C5606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 19:28:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b=ox6p8XzI
Received: by kanga.kvack.org (Postfix)
	id 576916B05BA; Mon,  7 Dec 2026 14:28:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 526666B05BB; Mon,  7 Dec 2026 14:28:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 464466B05BC; Mon,  7 Dec 2026 14:28:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2C07A6B05BA
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:28:08 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id B3ACC160A7F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:28:07 +0000 (UTC)
X-FDA: 85518172614.21.B92ADF5
Received: from mailout-l3b-97.contactoffice.com (mailout-l3b-97.contactoffice.com [212.3.242.97])
	by imf27.hostedemail.com (Postfix) with ESMTP id D03B24000F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:28:05 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=mailfence.com header.s=20240605-akrp header.b=ox6p8XzI;
	spf=pass (imf27.hostedemail.com: domain of brianwitte@mailfence.com designates 212.3.242.97 as permitted sender) smtp.mailfrom=brianwitte@mailfence.com;
	dmarc=pass (policy=reject) header.from=mailfence.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796671686;
	b=kD7vnM093H64ECh8srTdHbiG/fbxDlq6JUNdSpM7HJmhFeBVlB+qcZ6lge1bNhD6O1UM8A
	6e9wLtcAODhRFBLioMhnTjYe+hQCk0EN6ao2yAo1VNwDkVv2U7xER/cHQfTnvt6Gx4vUW8
	3ZsrIPgyG3cBc6OO2QtCXp8nl5ZXcSk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796671686;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YWc5kMCZr7riceojqSej1O+VnAwyzu8u+/lowlzC1e8=;
	b=2yNkMiwDCpYTs518tWhaGX6nU/SMn2yNjQH14lEwnhg5ey1xs2jck431G+4lh6IwkAK+34
	xMbwARPYCgFt5l/08E7cpzjV6uMFYrSHkIUm6qcRPj5/hkc+PiRy3+rQ9ysmUCP1xaAKeC
	bOnZb5Tv7T25wrY6ywE++TXiqS6VrNc=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=mailfence.com header.s=20240605-akrp header.b=ox6p8XzI;
	spf=pass (imf27.hostedemail.com: domain of brianwitte@mailfence.com designates 212.3.242.97 as permitted sender) smtp.mailfrom=brianwitte@mailfence.com;
	dmarc=pass (policy=reject) header.from=mailfence.com
Received: from ichabod.co-bxl (ichabod.co-bxl [10.2.0.36])
	by mailout-l3b-97.contactoffice.com (Postfix) with ESMTP id 547B62791;
	Mon,  7 Dec 2026 20:28:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1796671683;
	s=20240605-akrp; d=mailfence.com; i=brianwitte@mailfence.com;
	h=Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:References:In-Reply-To:Message-ID:Cc:To:From:Date;
	bh=YWc5kMCZr7riceojqSej1O+VnAwyzu8u+/lowlzC1e8=;
	b=ox6p8XzIOW9g71xW9Yly7P/+9KhdZiDiuk8gdMS6Y6/jKtYAj7o4fkYjONtFip/z
	rY6cvT5d0ci8Ql710GOhojupr8ANKV04e4QxZ8ERlkgksGDZzfNKrVSqG5+09+kHdBW
	DTAKzSQ1uxMD87nVGfIsVM1Ib59zvf62e3JLJqN7WsfUqOotdSq5BjxoE8QPBzXOXmb
	9sPLKx6T00APpJpbcmTVxyHEpCQYClJNcl9OUl7raQ2nACCiX41Exy/qNC2Rgkqu0LH
	n9YhrWfBytFeVw93iQMCzNP1WU18aSNoViPOjNckC3o0cjGtncKfUFvm20L7vovXlSP
	pOYOpnipNw==
Date: Mon, 7 Dec 2026 20:28:03 +0100 (CET)
From: Brian Witte <brianwitte@mailfence.com>
To: Rik van Riel <riel@surriel.com>, Kees Cook <kees@kernel.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
	Lorenzo Stoakes <ljs@kernel.org>, Jann Horn <jannh@google.com>,
	Helge Deller <deller@gmx.de>, Justin Stitt <justinstitt@google.com>,
	Daniel Micay <danielmicay@gmail.com>, Shuah Khan <shuah@kernel.org>,
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Message-ID: <1797780298.17208.1796671683193@ichabod.co-bxl>
In-Reply-To: <c4d5915a76f96a9f68613510e4647e93f10e1b8f.camel@surriel.com>
References: <20261023015345.1594514-1-brianwitte@mailfence.com> <20261023015345.1594514-2-brianwitte@mailfence.com> <c4d5915a76f96a9f68613510e4647e93f10e1b8f.camel@surriel.com>
Subject: Re: [PATCH 1/2] exec: randomize the argument block's offset within
 its page
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: ContactOffice Mail
X-Stat-Signature: hd8wupx5f5kxaqpjnummbty54k7jeung
X-Rspam-User:
X-Rspamd-Queue-Id: D03B24000F
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796671685-321030
X-HE-Meta: U2FsdGVkX19+X2Gjs93CmYWX1KvktuvD2hW/eih3S/SZdAROyrhW+X/x+4qanwGfC1xvcYksBmYuHaAUN3znn5TrJQlqrHbDjlHvW1EN8ao8ucEYBWiahmLmv5KVXsVm+Gxz53NPX0n+zWb2daGfFS9TsWeXzORQ71k1eNYx/yMM0EaEkz+vwKeTmsR2zngrYGHXhbvQEFei4DD/2pk9j7Plg2PP9sf8h3keXhTEbIBO1TEWZ594+VauQWhF+JH2EShOacf+UexSgouCnA2CbZLwvLWwE3lCOU3dC1UOumfmzh2oXNWM//YLuxAYm1sYa0ag5IgIwKoj//nOZchN7sQC2vWgybgEpqqhPspWYU38ESueMiHt0PkYB1EzAo40wDmlYFseZ4vg98O/2VKOwvXoII8TiR0zlUduKLRfsP69gACPXAiIUw0dzPr7FX8C62AUXE0PBGCu7TJb26Mh5NE7yWXEghZpcR8IycCgeDiEnb3tjhI6+ortE9ouLHm0wBl8bp7INZUZkFEY5efPnCbILP9FQNWF/nGD6JXdOg3gJPvgN4gpyfi5Jd80OtlUivZfpu1aq3bjozGcg1P1JUX5Flyz1EkcKai3vjVP1GdFlMolmDWNWY/Y0mzWRzEBrREjsz6tH4aIBLXwnb6O5YhLTuHFSDXoe3/yepEpUqQg5w79QNfBzlxQ6nfb14cdwhInpjdl1QKOWt1PyOQfTJgj+BbiqeYovHZY3vfQoCGbayRZuFSi6kcPX8cZd/eNHfD2QAuUZZ1LXBTaT20bIWl25lUsEv0gvv8c9LQ4rWLbujOWqjRbDo9uxNKJFVbcY8NZnBRiOeZoEvWuVZv3aFCnGLtASq8ccRnUgR3srS1EJByMmP3Q3ZAkZ2QWnNxtwsnmtKgSoATjfmnaQpLm8o7eauWWn4+f8rNv86xu4/Gst3EYbjxxoauZ8akvVIII6ajg2dEaLjLfkddRo0N
 UaH394wS
 OTPO+UWRBHXdRF8TRRVig3K8LD+d19KtvvZoy6YbB7UrD13JLcAjK6tHtLVAcYeu3TtfBOWum3ho6ZnPrJyy0ONekqH12OSu6eDziIiJMyIdBPceZ11D7I2qUBubZilM9Rev3x4gpaVO7+ESJ+ww/TW+9N4RoOKRY+FHArWpE23DCV7c1cTat+lGieZrXAyuHmDMhTTEGvwAMY4eRuG8EBaSzrkfhBA1UCBmSig5eehCy00alRxCe1wnxHttwp/r2/asUHBecWSF5bfKrUdQsTQzjSfpk3Aa1kNkndbObyr2Wl3Z3k8MVP+kDcYwV+fkKUVMSeTk2oQvBDBziy1lNDeYCmePP9twvLWegVTBfrX81tGRQt0YPfH907shQkt9Isbt0WTnT/ES3dCrZPHpP4xV56FTqBD35+Pw+Gg68K2ljC9JackSs96TifcIH6mhhi/FRxJdoEqT5amCnqvRzutfYqQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2026-12-02, Rik van Riel wrote:
> I still had to do a little git archeology to
> figure out exactly why that test is that way
> in bprm_fill_uid(), but a little digging made
> it all clear!

Thanks for the review. I'll add a comment in v2 on why setgid only
counts when group-exec is set, to save the next reader the
archeology.

While rereading this, I also noticed that a set-id script gets the
random offset under ADDR_NO_RANDOMIZE, although the kernel ignores a
script's set-id bits and so keeps its stack fixed. That only adds
randomness, so I'll describe it in the commit message rather than
add a check.

Brian

