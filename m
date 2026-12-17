Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9FF84606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 04:06:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ePmyRODV
Received: by kanga.kvack.org (Postfix)
	id A671C6B05B2; Wed, 16 Dec 2026 23:06:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9F0396B05B3; Wed, 16 Dec 2026 23:06:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8DECE6B05B4; Wed, 16 Dec 2026 23:06:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6276C6B05B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 23:06:17 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A53FA1A0197
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:06:16 +0000 (UTC)
X-FDA: 85552137552.07.2E7967D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 0E1D9C0002
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:06:14 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ePmyRODV;
	spf=pass (imf10.hostedemail.com: domain of kees@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kees@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797480375;
	b=PG6th5pc/wTEV4FrVhiQgo6zkzdyuu7AamN7dbYmoabBoZltuvjFopA3xgi4ZVTWLXU1+I
	l4Sjv2PMfC2QAuB+zo+CbNXr3FPou6opFhJURhmkCKAzb2WRsiVPAMKTzDXQKRnRYhnL0p
	UI47sV4SCkNsBNy73AXE0C/VxJGx168=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797480375;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wZA2PNTUESPC4806JNHbAf1XPu58UIUaiuVMCXGG1vA=;
	b=MzMTN6AuxOLbDEfuRsQpQEffQc1QV0vRhehIInqL5RmU0EQkn/c/7VjjNR95Me9bMErOlX
	rQLjblS34wDlrfKZhmNRuMDAg7eREYYMiOtvUlw0puQ2POwHoWkctgprGZrHFqYkxtI+Uf
	a5NJBx9Wcp5F/Ny4e6xbJEp//0xWYlo=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ePmyRODV;
	spf=pass (imf10.hostedemail.com: domain of kees@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kees@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D1093447BB;
	Thu, 17 Dec 2026 04:06:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B47071F00936;
	Thu, 17 Dec 2026 04:06:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797480373;
	bh=wZA2PNTUESPC4806JNHbAf1XPu58UIUaiuVMCXGG1vA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ePmyRODV1iBToUezqe2sEQ3MDLTRX+ymY0AOO0R+OqGS31Llpif2yN8XvtYv8CkmL
	 YTNb+NZVGYNUHGvN9KqweKmNGJu+mru8/l+l2w/bUUxkKT1mdLC8EAhAdGhnkH3h15
	 /NvUrBCjtT0VCVXr7ICHvIVYMvokmQNv+Ll3lmn7HNukDuWr7j+12q02bNxgx4ktcl
	 M9hA7KqlJLVPEYFvt43V8+UMJxAAJpxu8v0vRdkFkZMpDrS3YmL+9+TPioYZuZyPXd
	 9zsb6MOiaj699/zkOEjvSPe0rsnf7ThKyjAwaDw1etsCUD8/he2zBNpjAlRv3ba5fh
	 3TLIcgHEXavtw==
Date: Wed, 16 Dec 2026 20:06:13 -0800
From: Kees Cook <kees@kernel.org>
To: Josef Bacik <josef@toxicpanda.com>
Cc: linux-mm@kvack.org, linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH 0/2] binfmt_elf: don't ignore a failed unmap while
 loading an image
Message-ID: <20261217040609.30c1ce-kees@kernel.org>
References: <20261030-b4-binfmt-elf-trim-v1-0-dbd8683bccf9@toxicpanda.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261030-b4-binfmt-elf-trim-v1-0-dbd8683bccf9@toxicpanda.com>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 0E1D9C0002
X-Rspam-User:
X-Stat-Signature: o5xbu61j1uyasxxa41u9sxmjatx5msdj
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797480374-744670
X-HE-Meta: U2FsdGVkX1+ov/XNzyMxrwNuUjFqJ4na2QCJJSQtfPCr5bFeqXRXDpNadm7hIW+iY+L0XpDqdnv6Njk1A5od5HfD79UjC5U7/jpi/zBWlLa+o/puVP5sYrvPk8fegNu3wts1CAcaO/gOjnxRDja9ov4LDh/txiHADfs66vcm42ZrCybLjlePdq5fpkAIsxBQvsOI8xNpRq5NMu4fWsJwUoStHLuIp7np6jP3Yl9GJMgixtipDT1RCCpoRXAPkdar5Nrof1HmfCIpBHrZo1KSF7hsU1WiuLliAmaOdPF9h3nIwrrgcDgetHR7Goe+phSJQvZGoiE+uZFat47CYAmNe2KYThFPFycD2GcwwYeQJQ/zfmmAaO+heU4DxRdif4QnSyKUpdPm1lTfIo369nMXi7PUbwjh8wLwHUXivlzWHb+Bxm5noSLBqOkdg7JpVewrq7tmBrS5vQD4XaDq8CFuS5bYhjHlTqLGfOvzH+BeLhPvkXBLDAsTS6UdxEyMZNhGKAmI3KAJZXrhroNaHHPEC5PMu1AJPF0j/yB7/6mNlHYuwBV2f7ZO87U31gb39XomRBYfDD9cBz/CKjO2C1lM6WFTXa2DM4gyCsTBtMAC+DD7OTZ2RT0IOqUOVvR0jtOhTNIBBIC4xy2LdEZiGirPfeyVjQVR8gFw9CGErMImWkvxAbB4KwwUPSQWl7FFSc3NeWCDrviVuu1yzrcxuKtrx6KNzTVjR15NlMgy3Z/Qy2tzKEh3Miry9SWoNuttES0q0NPUFQ9Q/mfkBquvBrw7qy26ClXl+teAASi1drTL/9ig9jCOBvoz82W8TxWM6Ps/mnnOrZZSnNmngpkO/iSdQMZkuJOVidXrUfPkgC8xEZ1IFRYVe6JtUPVUZmodpFEpiGK9qE45SsfiM6BvBa2Kd+sHCH0HnvcOvi7KgaZpQEQwERh58ieeSR/h+7lW2PY9yf+vuGuTqqZ+KvFAXCw
 2XQ/Vd+2
 YwSixytTFFqYFYe+QxYsnIz6RdJT7z3kGap//9iJMt9P5UhhdFCFKPlLKJxy+aT2EWzcWfit0GCXVMfD4Qbd6Sapt+UQ1n7K2BsERhU2OBcaX4lZK91HdXm0e7zz780BhjqQ4NYPFiHvEAncg3dPxtOCKpkVf++co83ftGvwxjJeIwsunIYUItG6ItpokIml8C4tso6EivTx9OLWGdXyVk61KX5NPK73U/t+roiZ/Lgaxda3nCH1bJiqbeSE4dd14KiTPxWSfLaf3UOXBGWLaQJ8cy+xvaLRYpF7jYQoEYPBo2w2bJcWTzJa7E36qu4/HmWjH9dWptAlhEkOXpPhZpxCFetRhMkSpx/9nBlEWoAfmXxuxcVw31TxTiwtJDIeElbcpIm/CAUtFoQ5fvcGAxjFjCLZz7iu9VjXV6hZEyL6TKoFlJwM6IipsqI2ob8UvOMPK0111MTF5qdampblezCvALOPaqs73OyxwFDW06No00URvvcbo4VtTKuArIVv27/kGw5dE6QqKZAEzEptJmuYDYg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Oct 30, 2026 at 02:46:03PM +0000, Josef Bacik wrote:
> I tested the first one with a loop that fails each allocation inside
> execve() in turn and compares the layout of the new image.  Thanks,

Thanks, and sorry for the delay! I did the same with fail-nth on v7.4-rc2:
a static PIE with 2 MiB aligned segments came up with parts of the image
mapped outside its segments 3 times in 3000 execs, and never with your
patches, where those execs are correctly killed instead.

I'll add a Fixes tag for 3545deff0ec7a ("binfmt_elf: Honor PT_LOAD
alignment for static PIE") to the second patch, and Cc stable on both.

-Kees

-- 
Kees Cook

