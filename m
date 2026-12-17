Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E24D3606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 13:10:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XIrOtvPT
Received: by kanga.kvack.org (Postfix)
	id F31AF6B05B3; Thu, 17 Dec 2026 08:10:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EE22D6B05B4; Thu, 17 Dec 2026 08:10:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DA9C66B05B5; Thu, 17 Dec 2026 08:10:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id B4FC06B05B3
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:10:39 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 432CAA02AB
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:10:39 +0000 (UTC)
X-FDA: 85553509398.19.E196994
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 886D3A000C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:10:37 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XIrOtvPT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797513037;
	b=EnhnmQ4tPPPhy19xke3X+HuADZlyF0IuDv8vlOzwzCUwrdvx9e7fCg+dxqhtKF+2sAC4jQ
	2akXN5Vrt6zR2R9t4H6WnVXLRztD00FhDBwBLlGoCOgJ+h8yiN8W9Xt24feZ7bDj6x+4De
	3NqqbbLMPgXQQi4xUt40wfsMoqRl/hc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797513037;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=s/xL+HqVSjm5WGFxk4djRb2GXLDwHm/qIJbDNXb0Wuc=;
	b=qPz5s1TyS3RrjF0HuDoa5YDGx3B+E4dQkT/Xu4sBb+KJeF1dP9ubgXGFhVdUw2KHFl1jYK
	j1eoV7YIE/QTE7PW7ZlLAORBqLu+hXCV+dKMKkwc2GThyaoNGqU0NE2l/+SDKZNY+iHuZd
	lYN+v4pj8BztP3l+IVBIayIVKZbPD20=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XIrOtvPT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DCD09618C1;
	Thu, 17 Dec 2026 13:10:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22A2D1F00936;
	Thu, 17 Dec 2026 13:10:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513036;
	bh=s/xL+HqVSjm5WGFxk4djRb2GXLDwHm/qIJbDNXb0Wuc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=XIrOtvPTlDUSO9wAlGGaQ7ed91vaO7rN6CRQDmccgw6uOtb4v5Iiy7qvnVMBIRa+r
	 D8CkggSVibGzZw+Q/Dg88PwjmaQheUqbY6kC0NoR186eKhC2s+inqxDejkycOmvaVS
	 eRjvjCJBUMQeTargePxUEw16ocsKQPyqWQGQhEWnK8oWhv1V5tOzOxVxCGTF6f02uP
	 klHuxBWTgToxZiHScoW7pMn++Vjxvz1971mwhPVvIUbKe3cBT9KYTQ30H+JtL22qEw
	 a8Ih9Yuhn+nWOk2C9cU9haMjYHH9CEUyRMmPByMxktLu8T7CbFSQGt3dfrktXHShxP
	 s1ugZxjHWSTeA==
Message-ID: <c105b76f-50f9-4820-a40e-6e868f07c30a@kernel.org>
Date: Thu, 17 Dec 2026 14:10:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 00/14] cxl: Add support for credit-controlled CRAM (a
 poison-proof thin-provisioned CXL compressed memory)
To: Arun George <arun.george@samsung.com>, linux-cxl@vger.kernel.org,
 linux-mm@kvack.org, gourry@gourry.net, jic23@kernel.org, dave@stgolabs.net,
 ljs@kernel.org
Cc: arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com,
 Vikash Kumar <vikash.k5@samsung.com>
References: <CGME20261217100644epcas5p49f8e333e0c63471c9a221ef170536290@epcas5p4.samsung.com>
 <20261217175353.3734845-1-arun.george@samsung.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261217175353.3734845-1-arun.george@samsung.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: nt7yocmnjjjmpdcsqnkjpeqhgwc8t5na
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 886D3A000C
X-HE-Tag: 1797513037-266856
X-HE-Meta: U2FsdGVkX1+DH2AY7CrpX+dEwWGOp4clHGlbjBNzqRQpOGw2j7yy2n3ARkrioRgHV4pD372lxTdYTU1+1FXZ4OyUME9HTaBXQQW7zdVhuT24Z9R/zJbFbS0DDjMCqGWjqKJmOHhzhSjL/yK2+fSYPGEfVYAruKf6kGfLE8g7EPY3jVmP2koZJ8+en0fR+d9+TjH2dvp7FoV/MLmmKY7g/UGXcUMqFxD2C5N61BBU+4+nhaQYvN/y+i5/wuQWZC3Rgc/W5xd8on+01EZkR22Ru4UynlK6ulTPvFr6C/yrFp/v2zqn+qodIaJChPlDHKFZ5eFXdBwr4NuQr/r9rH6eJkaFylTgRco0cYU+FciXWukT0tHnS9594AWpzHSZh5HsVDJVJNFW3fQXrtHt7QjTybFE6XskRhGl/7CESOPFSGByfGdAfS63OA1brLQbpy0Vj23Xy+lPZyoe0xK+N1E2rpzRC/iBbDcKfJ7vk5fI7qMoPdqY2k+clY9WzOsYlJhENqBaqA6gzCo4FM+NwGTBqlQ3rus53EaRrhtMpn3CJ7OpYMETyFFoalFazarCU/7zEQDvKoOKfeY9G6FQ1Ty+bvwBkOAeyGDdH9diGEz+hmJxmHuKA1Bq4cF/6SjEDTqc/Lk2fLlHLtZBT7TzUNUrSsmKWzIJpotp3wFPZz3UEoy1iAh9tKgWp6wR7B4orYg+GcSvglDP5+CL1J6MelTsLwJS3zz1kGJmmkWIrs6dDMi1SqXxt455arhEMyZRvcFFDsoaQAc61NR+Wm72ENVo9vmCf5Sc1KH5k++aWmke/yZXfJRLSpH30EiJCWz2bL0754X7rA0r3raSm16YkcXndTvsc2C2eInfaychm1BRG9D6n+S9DA6hFnYcqSYyIAFqNNiJqi8ZhduLYYdq+oa1IG4QsidUa+rcUbceedpZnlGK5ombHf7xiXswCZfoMyC0Ptb2lLEGRBJK9fYqnzw
 gpWjKQ8B
 /a1GOSS6vV2WtBYda8OXdxM3rLGjPjCHISEHvnhHTh07NA0vbxK3ebMz48+4FDEH3vvrvd25sBUa5X0UGwvOV3xeUrmNhxirmMWAuLtn8Ahvn0hHUqFH8G0wAkXfKlPAh1f8hBIbtcGtYlyz8AoYlEiAAQ6Cfhb1LER4rJ12qCdMjzJVYoRAfBKtvz8EaKYKhUqGx/kPQexGx4anxvYQZ+SpfWOqO1mMRyCinyrgRL4kSmh733aF682g6MtA0ZVQMiLOXpwmEDG2rix1KoxdFvgsJUAnr6DjGSC9E23UP2DMjSP4xxKHjc646L1lTW+dbJGgeFdLBukHIbIwXXU9REWil0XVI5AoMl+IPYPz5bdtgp2HNSUW/D9hu965XeBiAOlwIm+ExKyUipe5GXuGTYWJrURcXAeW7jJkYJn3cxtt+TtxxM2nJcNy4ZkaH5kUupt6/1aenMBDVX6XZYgqAh9ylBzC9MZDdw/6FBGy1ZDhxvwWLrkTzx/jmwijQ91E853L0+uqzNcG445jpVvh5ctDoR3s8mBxTKV4Gj5pHXCtcPmWgw06gebbr2XRxBKtzMPyT2kjdhD+S0DhzWh6ilfpnyjLK5QCqsIWOhxGRf+BlVvo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 18:53, Arun George wrote:
Hi,

> This RFC series adds a credit-controlled infrastructure in driver layer
> for thin-provisioned CXL compressed memory (CRAM) devices. This approach
> introduces a device credit based write control for thin-provisioned
> memories. This work complements the 'private node' series [1] by Gregory
> Price and together they make it possible to access thin-provisioned CXL
> compressed memory safely. 

Didn't one of Gregory's earlier series include some CXL compressed memory prototype?

Anyhow, it's not a good use of our time to look at this driver here until the
private node work is in safe waters.

-- 
Cheers,

David

