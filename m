Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BD451606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 17:57:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eUSdZ4H7
Received: by kanga.kvack.org (Postfix)
	id 920986B05B1; Fri, 18 Dec 2026 12:57:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8F7D06B05BE; Fri, 18 Dec 2026 12:57:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 80EE86B05BF; Fri, 18 Dec 2026 12:57:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 4EA0D6B05B1
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:57:22 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id B9FADA08F8
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 17:57:21 +0000 (UTC)
X-FDA: 85557860682.18.B7E34AE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 2A11310001C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 17:57:20 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eUSdZ4H7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of kees@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kees@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797616640;
	b=HGdsRAUWN0RVTHbGlcgHfUncS7P/AnEe7zk8FXrCD8BL65El6eaFKFafxVO2ftpJK89mMX
	cLt3OEjK57gFGFtx6PqvgUtaR/YOFOfFDI+C1r00ihh5inA6BG02d5PnzKV/87+lz2R0LB
	/rddJ+SUZgiOj8yTOgLKaIXTyhiNf0w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797616640;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mBExYq8nTPl3Sw6sO5BERrsxBTxJj1dP2LlXRt8uezo=;
	b=vhAsKbvxsEbbfHOgLHXe6yGlFe7py4d0GtgncacyIp0LHAm7Xx+DTvlWV3C5xHZgA7rBZe
	mkW/4uajkrkaPt/NCqFaAoYTZyzNmOFdnHAuSGfhYb6g+BHbyR8MDrLBVv2CwT6AlgnMDp
	gobQmvDpcyzr9G+EIoz55rb/elvIKno=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eUSdZ4H7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of kees@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kees@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F043660A9F;
	Fri, 18 Dec 2026 17:57:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A97FF1F000D9;
	Fri, 18 Dec 2026 17:57:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616638;
	bh=mBExYq8nTPl3Sw6sO5BERrsxBTxJj1dP2LlXRt8uezo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eUSdZ4H7R4V0GxsGbLxdgocmnQC5rEuR0nepP/SXSsIhyvIqpWcrzARPPN7Dzdpxt
	 1Fk2qJvm5OWWJiFDxvx5N065n6iVzTT4gZrPGMi25SIvPYQv7tETCa8rbZzpkECxfp
	 SvzhFX/lN7VXbMU4CvOEcdNg46oNcyPe7pHcidwvaOifx0byJnH0F0HwoUamwuZ1Fk
	 1CIA5vmGv+ojEIpKx9J99KtCSFy0o/b80U1ta9ZCfsQpt1OmKsa6M3fLOcaGT5wN0G
	 iqR0EGBBd7X4ITd0eUvc/2n7Kh8RrINQOAQ98Q35ooXeF6WhcJ8p1Zym9WpfpIovC9
	 VW2i92EcGaFOg==
Date: Fri, 18 Dec 2026 09:57:18 -0800
From: Kees Cook <kees@kernel.org>
To: Kyle Zeng <kylebot@openai.com>
Cc: linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, outbounddisclosures@openai.com
Subject: Re: [PATCH] exec: serialize argument stack bounds checks with
 relocation
Message-ID: <1797489672.f4a2a7ab5e466e2a@kernel.org>
References: <20261006221444.35641-1-kylebot@openai.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261006221444.35641-1-kylebot@openai.com>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: bph5nxf4bjdkeexj1hpe5yto43b3rwo7
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2A11310001C
X-HE-Tag: 1797616640-227697
X-HE-Meta: U2FsdGVkX1+5NgWzib4YHxQm6GMaWIKGYs5mg+bcD+Xl/dCpy8f899qV77KUhCpoWa0rHvCcMHOk84JO2u8aJBuh1duuCn5DG4wIbySHLHOSH+RRGKbKnIpWXt9dcUVz04ytsclyqrP9QlgnZfpFxAmBlg+LWYRC9ugV+DbRaqTWlyi29yDFBp+Q8bAS8OIpvcaUnWL70c+Rw1mqu3pQ5wRCUrvuJo3lu3XoeaEH405L6lvUy0M4Fx+z1D2Al+RsceYRsW1NCpl2Oke/jlfw2WL5id7zAtTCojXJgLDewW6kkOZ214BPzHhuukr/P7E0dO0KesOCezf0UVwzbOPI+6y4Q1vZQR+10zZr/vAiTl00f8b5DjwsQUujCss7U6urcF6cAxhR1arjzvWA8DLyOonDTrAiH1xx9TOhsKsVEqq5/u4LyQGUMxJ5Uh7wxptcoDTOWRIAHTCD5pqAaVJMOe7JYu0oAoiksOmgGxMhjAL5phHAo/gwoDRBIdXB04blrmnJ5Cn1gSsGkiMIPe3ACWWuu/Qbb9nJR1DMwQ9NS/z1IqHykD7gJUUdkF1bBNuKx5+wTcgr425J4b89ZZIT0wxPcxA4keAmGazdcer9AjGgqqu0KV/4NEaZZFtbdjIRme/7IJB3w+upsc8oXXqdWlI2tYGOaMWJcPEHOqrlgtQmI8EGsZM1iUGK9Sp1xuwpD/iPvug5Tvs538w6pOjwWl3DAL5VXvjSJF4twwEEDwOrdz/fWbPclV/ajv37ZdLahCrM7LyWz9n4+OoqpaAmNw43UWvOv5a+VK9uNAM2SSjDoH032iIvAM3pLn8l+0ee3z6kfuZNEOmEcLZ9cC0qAJpVcY0jDV/vqBd+OUuD11OMG2a0O8+T8UM2FNGNoE33Tr1qKwh4spbcKibLjRMlOmR4mJRdxj+enHwYkEsvGlqAvMI1dkxK7t0uaeR1cI/LPsSE3EUPuTv7Ggb0UFL
 oTT2CTmF
 KI/La3LF0/b02zB7py8uDUTm7EWRtysFqVUp1cxYDdpcFvew3h/mUxYUlNk0/BmiNt/4WCDaHTirbGO0EyIlOMT1MP1PEzIWtzwD1Vb781PSu7DRxW3CN3Tcbq2QLwQK835do0Otial/BnMshwqLE8Ut3SPbArq4ZrDnjRyr8JYPKnFTdKXLIM9vExvQ8nOYnlr1PCTmjWK+t4W7aPTXL7DU1fr5e+wHlLzFrbGGVwKJ7ph0aSKY4OHcgMEp5x7GxnyYUKUk0c8Po6a8dxR0+pM359iGJ4AV1fD1gJfKKl/bhHxpn078zALCDs5qlOJkxMvw1MwILhEh7wSluis1bGdl6y2T13tU9nh8RCPFnVcLQCg23p2aIPypUr6YNQDV9GmJdRNz+UXWuSs896MEgXOfPKLxcr9FEAbA1FZBJK7/hGfIcq1tXy1AaYU8WDpAnoCoN0ybSebC0CuomuxkJ2yt9hNbMXgdQqwvDaxJIhmxIYfNGl1dY/wBdvm0xsARNRKEOaziIT+bRS08=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Oct 06, 2026 at 03:14:44PM -0700, Kyle Zeng wrote:
> Acquire the mmap write lock before inspecting the VMA bounds in either
> stack-growth direction.

Sorry for the slow reply! This is a good find, and the fix looks right to
me. I'm going to take it, with these added:

Fixes: 9f834ec18def ("binfmt_elf: switch to new creds when switching to new mm")
Cc: stable@vger.kernel.org

-Kees

-- 
Kees Cook

