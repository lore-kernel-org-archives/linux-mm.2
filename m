Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B5590606A330
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 16:02:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BITcF6H2
Received: by kanga.kvack.org (Postfix)
	id BC36A6B05B7; Mon, 30 Nov 2026 11:02:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B74616B05B8; Mon, 30 Nov 2026 11:02:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A62836B05B9; Mon, 30 Nov 2026 11:02:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8AD396B05B7
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:02:14 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 2733F80AE9
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:02:14 +0000 (UTC)
X-FDA: 85492252188.20.EB3C1C9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id 6D7F8160020
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:02:12 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BITcF6H2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796054532;
	b=s12KmwW+RexDsRT/uJ0kCkyt1Cgzj+v2Q2EmuLx8w4wEH4g3M5TaV1FMpnlYXgXURbW1EK
	/avXRcu7+ygX4IOlDcbx8tCqoh7VR4USHI70fMFe+9OcN5u8G+UjYSUQgGWcN1+52Z1UEO
	PVWfcZYUDqENoixBKkd1Azx5qsKYpvk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796054532;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NhOMobs9bFMNwxetRdJBuZd0G//PdimdXxU+Kkzye8w=;
	b=Fuzzny0SBR7tX4rYRRilUUr99pootE0/1l4zMpvI1sgIVb/illBvXc5aPpJp46QUNGtIjW
	gcORS67Sli6BzljM56GGJgflohG7J3Oy2EBnfxwXBTQzCKY680oH7O43rLQqPGhCH1TEOT
	LdMPOJurfsE3sOdWouwI5uU+1apuyQk=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BITcF6H2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8AC7A41428;
	Mon, 30 Nov 2026 16:02:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E8261F00898;
	Mon, 30 Nov 2026 16:02:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796054531;
	bh=NhOMobs9bFMNwxetRdJBuZd0G//PdimdXxU+Kkzye8w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BITcF6H2iSghLWzVrQzFXPuIyn/bbilmj1yKgoniWq+/X9N766IbEsHsb6nxUmYJt
	 IVukgqGgw97uC9lTpQbBRCuQMen1rQAJU1QHivpHcVmerNl0OMuxvzyMESy15afIvx
	 pICwrAY5Y5b//rbtfQHRUriA7piOsB0ipUT23eaOK4fgakdGihlwccS4sQrfHxmqOy
	 lc1HTWsHdJQroFK+Qa4SI3PYLtTgwnvVncRtL2D1T0UJHlJAs1VivUTATr/Z/6ivur
	 es8Z8SszFYWk5BFUKUJAnaaaUY9WrUQVaztfyjc4J2u3TTfkk0wWg6f/qe2i+4+rTd
	 qzKW9qlfLKOfw==
Date: Mon, 30 Nov 2026 16:02:04 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Zhenwen Liang <zhenwenliang@google.com>, Zi Yan <ziy@nvidia.com>, 
	Andrew Morton <akpm@linux-foundation.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, linux-mm@kvack.org
Subject: Re: [PATCH v2] mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test
 before the huge_zero_folio load
Message-ID: <aw2d4UkU9rH-_GVC@gremlin>
References: <20261129125223.1182465-1-zhenwenliang@google.com>
 <0f23727a-400f-44b6-8932-e06179b34ae6@linux.alibaba.com>
 <ef6a56db-d5ba-41f1-a681-a357fb64abab@kernel.org>
 <aw2G5Tl82ZQ7bvL8@gremlin>
 <1c5a7108-297e-4a1f-bece-c1c6be170077@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1c5a7108-297e-4a1f-bece-c1c6be170077@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 6D7F8160020
X-Rspam-User:
X-Stat-Signature: hamxxsqap4mik8pytjwwn114wydtpmwr
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796054532-900576
X-HE-Meta: U2FsdGVkX1+D8aLcMSpjC9UuKO//R9NlPDL8sUHizVtOgIH/Lptw+8wcbPh4OSyixC9Bco8yHpCMDs7cArgi5/jj+SVMy/rhEI8amCNR+xB04/9mB7tjvBFzuqsy+WD7ZM0m47gFRtgaNAa27bD6xytmy/b7Ppnkwz3/q01WMXsyj66ShywnmYFFkTPHpGaOhNFuxnfrU/VUiQRnAYsLI7uem8Q8w2GcJS9DVPL27LnwtcYKZyxhfEfJHSw115eT/MHMRoYUmckfnHuaynT+Itu8NVh8ABbpGPAK8WxVU3nlaO5txn7bnEixWeWUfxjQ5MfTA9gyXyX845GZygXsbkX5FLR3USxKWo/l+94jcy67hBn36MMF70g37jIKphNLpmERJjNoJBYGPdWhPIEhqNRi7sqQZSxMOSEMvMK2gyO2cSFMgQPycrW6uXcvZDo5hNgnuWUe1KymZCxCWjK7oiyLzN8MWs1QEyNkvu9OJa+gpy0HoVTakBrfJ6nVHRikS3O13ATTl9ePpLaDvjex9CzHtupKWe6vesSXXt6anA4GQzjswwrMAhDYY0VO5H/naxUfO7HEPh6Gpy6CIZVWD41yGTA/Zse+4Nu2T0v40MioT8Cr1w4dYTIPwKHhQzbmX64mzUrQ7MDjd7CMCOHn3RS4CuBw5Pvvz2OgWbgoYTkHxy5NqZRGe+Aya+4fxdXVMGqmLtFdo8YE4lr0ACeWcv9K123pjzmQlcVdwKCZzYFs0A1mhdrS3xIk7ThYtsq6UudMgB/ThaKrng9jUvYbZ4APgpE/J8zRyM7/Mm+CP1CUcLjMNCLaBnSipDgWjRHJlg6NnoItZwvjcvr59xxlW4Ty60pC4aUlBnkdvPQn7nERHri1QwqAnE8DAosGsD0Mk8BgBNH4V0jqQ9dEzH9babHKTWJiiIQW806dp3lnDKLr7kdc+P3A2mOqTAc+EWFFe9D/9b0d4Y6oMNS97Hh
 qFa02QjZ
 OWRrK+oCdz8pOxh1SwvPmIaZL8qOw9NQmQLBb/vJA1h2++bJaX13JVXmd7INA4+BIAHL2vr+H1VFO2RwILX0DWCDtYoBlW8PP8EtLuAFWcwf2JGSX4wCPJK+PxQ8MvW8dkvb0ySBPP2+kac842SGTUZrraCzqnIYwSUPI4hzT6iMyIFE/UnuIKJLYH4/buBE0u76BucNopsO5KGQpxOQ9SlXl0RoLQGZmPDvvMlsu7GP78gsD6p/9YOHZesqhpNzjM7K0Q+FRIe5Zou5Tbj0q//tZsKgC8l/ApqcPH1y6/Qw7/Djg/aoVRPz1Lc0VaB+zEjmt2KwzsQvehZ10mLy08te7+WrrJxTf+D9IX9r5LHHpAhqtCZkum9pimHO7quuVzD3GI4Q9RfCXQ9rJZ2CIg+Bs/YPj9NdTys45SNts4rZmEBIbZtXdju98eRbS6nIJ1aQ8BeOuIfUlgSoEoddhbgCFnbj70nLQpNlv07EkZ9pVNiGXd0WvMmQYZlpF19yz0qnSDoIMYispZKssM9aUuCnRiA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 04:36:35PM +0100, David Hildenbrand (Arm) wrote:
> Can you take a look at v3, if your tag applies there or whether you want some
> changes?

Sigh, I guess that thing about not immediately respinning is not a thing after
all..

I'll take a look.

--
Cheers, Lorenzo

