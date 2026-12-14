Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 26344606A33F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 11:23:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=atBuqnih
Received: by kanga.kvack.org (Postfix)
	id 3FDF96B05B2; Mon, 14 Dec 2026 06:23:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3AFF06B05B3; Mon, 14 Dec 2026 06:23:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 29E9E6B05B4; Mon, 14 Dec 2026 06:23:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id F32746B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:23:49 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 0A44616032F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:23:49 +0000 (UTC)
X-FDA: 85542353778.16.1BA4BB6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 3F65020006
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:23:47 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=atBuqnih;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797247427;
	b=NAl9imSTsyPfotLWswDxGgrRTkYQCYAg13VGG3t7CtLS6xADMVH/vJwosnIp6zJT75Af36
	We1k049ZkUXnqG/vNcbxDL9Zsr0XjgxfhsB0gMD7zQz6/jed1AIc9FMnpUyNDeK2dXO4/8
	WnpD2NBE4ywD3E1i2JhhJC3pPo5Ifv8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797247427;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4KxVqSc4wzN+gIZNqCac8ZRG4DE3Tj1kE0CulONiaH0=;
	b=ssJj9XeHdPtKuQ4VjLLUrCbvrHxB18jL5TjGcUEoCf8PcGTAPdDVLLPWIe6XAGPAdWUUBo
	tU+EryaFIbwUOw9Ojy2I2PmfZ8utrowBAWWuAcDuIgqkG+q1ErPoXfLUFyLUGOI948cHJG
	HjN3my/T0okv1gBG0UWBU3QKRwyjgB8=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=atBuqnih;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CAB5E620F8;
	Mon, 14 Dec 2026 11:23:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F4291F00936;
	Mon, 14 Dec 2026 11:23:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797247425;
	bh=4KxVqSc4wzN+gIZNqCac8ZRG4DE3Tj1kE0CulONiaH0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=atBuqnih3K1QHrcUKp1oryR8Vs0GPkpEq9dLxCMW+ENufhz11g9zc6eem4/vLDZXA
	 EWcvMzcg2qcc3Z7IXncALM6AslgUttMSlh/OdWRgdjtD6BneZ1alGlpT268AEgxKTh
	 zfK25sTX8mJNt1Smt7ZOxoE30Et7GcFQ8Wyww0PNdZtSW0wy0dmNWiR/6ZZv9csGts
	 LJKfGuu7BUhE3j7t69Uv/yWbuuKkcyXOd/kqpRRCl+TxzYYBy25zGbP50ckYetE53D
	 QnYXCe94+K0QYDUQ1bTFwtJ0gCgMZS60uYgHLlzTu9wptHNIxLAdkf7eQapF+T3joK
	 Xl46SHDTuiK/A==
Message-ID: <f8e267ea-469e-454c-b19a-d408a37bbf4f@kernel.org>
Date: Mon, 14 Dec 2026 12:23:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [GIT PULL] mm.git MM updates for 7.5-rc1, first batch
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, mm-commits@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261213204928.054583c406935e88959c4b6c@linux-foundation.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261213204928.054583c406935e88959c4b6c@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 3F65020006
X-Stat-Signature: kcejft1fqpehswjoe3rhrj8t76zsjyfr
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797247427-393211
X-HE-Meta: U2FsdGVkX1+dDX5Q7Ew5kwxvmxiYIictXyv5qf7Nw3DHr+KPOoTyMrfGiy8AEuF9I+gatRV+MD3GdYkUJRSrtfyzBrJnBEZD4WNDojxDLgr7+Sa65BUzCgyRGIf8AHWOuLBjRiy3e1VaQje6Zo9NUPpj0UHXHx159E8RrFrPEhCQv/QsLEq2FiDWrHR4fvAM+E18Ln0DzF9Zo95bcxjhJQqJyOPM9rZTzYESbl7mvalnDeRPvGpYpeKp8oJnZecYCQxOlH2spoglr2xJCtaEBWh1b8H53ZHFMN0vKyCqkDAXhM79f7Bi4aYmFYpsHNyo6AcQGQYIN2RTvoRikslNwS4VKPH574sM6QvCVo9qYj3WRUW9A17O76kwtyoU+t8KCSsGLZRKcwXAYlmj79Gp1G8H6eA/LF0ngfx6Zz46jwAI/+mUC+gX2ulI5pFLehFHBgmNNdxQ+IB0g3s+hN0UWFbovEe9vhX54icAnqWmgNe1xrjJ0qaITRxQUBZVnjuTMrx6Q7sDGY7lqobMiWdVphoOTZCt8ity1vFwihu3zhlWfawi2bmXNLD/8Ajy/ivQZ/ZyMgod9Oz4l4rlTXxF/8Q8qMm+hiQCai5nX6jHs0TIf/1zqCNID8nju8Eeki84p2P/oGKcDimY+PtkTztZlCXhpJHCMbTfM/z2uLA4dd9EoX8l8nZ2UgobBKDaqiQ8YpAbTIxHnyoODORWqVTz0ldnm++PQ2o4bTRNVGmxXo4YmJMpY0/JRGn+35iQvapqLRp3stMHD10dyREH+uvQrSWYDQg9KqP0bbOh7VwNCi2TnVjP5QSjwRhCPPngGs3HRsFzGjGamP9MCcWTW91viFKZKJyOZYv7NRwoGLjb2gwv4e20aYheWATqylz61TX/XfPX6gWSRDkeWaFeDZx3fruk+GmNLoo27hmtP6ZvsCoiarWCE39fu/2Xc+73cphPKT498JXy4dbVH/NuVWj
 rIMNvacw
 cuGoL5EZkmHeQOnAbeNEe1io6jENNalbDIvG9DP7z8FwnF29AbEWmgvpYADqN3Rob6KSptQ18BOrEo5tjaTx4JFEGAUBCwaKqYLFZf/IU1fvVoEs/rnlrvi1pus5szkS8QJuuV5/iic+DIPwVh917tn9h2Dni4izv7oWCqE60ivT1ls3y5hG9/CLbclTtS92JdlTBAFtn9Lpt5zYhbf9t2u7r7XR6uqDQRmIEjX9Wyh+AHhhaTIHFq7B8Je7bCgfn/Eb2g9u1htd0yjoypIhbaczLph1DjOq/Ek1DBmStq0qi3idAzdg5Xv2g/Gb7uMu/O/6CfsnvVr9ZKptglKxE2IXHty2DH7QRhp6Q3uTCG7gqvJouJYbfE8ygUizbbzt05EMzwI/PsI4RGZfxQdOXp1mdqoj2/qHPuSQX1clgm4xIrz3CkAIu7M5MGzAE8RdayQUTyvZwYIPoFbIrv/BHbWZUPFzD+itooQNlifranNKBl9J4EI2FR2E7z0BuRzMNEMyEcLZnxonW9yQhJDEzzvTkY10qH5dAmwkS5CaTn5rpIxykWBepHEWSYQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 05:49, Andrew Morton wrote:
> 
> David, please merge this first batch of mm.git MM updates for the upcoming
> merge window.

Pulled, thanks.

> 
> I know of no intra-MM conflicts.  I know of one upcoming conflict with
> other trees:
> 
> fs/super.c, vs the vfs tree:
> https://lore.kernel.org/all/axAWVwYB_NkDYXFa@sirena.org.uk/
> 

Ack, thanks!

-- 
Cheers,

David

