Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D4FE4606A31F
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 15:23:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=K68rqGK0
Received: by kanga.kvack.org (Postfix)
	id BE5AC6B05B1; Sat, 28 Nov 2026 10:23:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BBD686B05B2; Sat, 28 Nov 2026 10:23:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AD3C76B05B3; Sat, 28 Nov 2026 10:23:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 85FC56B05B1
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 10:23:54 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 0A9E81206BA
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 15:23:53 +0000 (UTC)
X-FDA: 85484897946.04.B49362F
Received: from mta1.migadu.com (out-36.mta1.migadu.com [95.215.58.36])
	by imf12.hostedemail.com (Postfix) with ESMTP id C9EF340008
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 15:23:50 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=K68rqGK0;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf12.hostedemail.com: domain of enze.li@linux.dev designates 95.215.58.36 as permitted sender) smtp.mailfrom=enze.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795879431;
	b=ItGYze3ViNSVBfhhMjbKNyr4FksxxYwi3+B/6MnpY+3Iz12rzOyERdAp6pW0a4fthcC0w+
	zpZZHt1yJD4im0JqBTcgYzFI0MpdiqCJWaQ8WTxgp+0sGmu4I/tcqq7dQRoTg3bGsLgkMy
	Rn2zw2br/VIiJQ0wR0v1ABWIZp5Jyys=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795879431;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4YoytxbkydaKisCHzxvStQkegJXD59ztmVMjbW0PKus=;
	b=O2rSmNs8P1Ajbk/Ag5g7rP1IElNfngvgkcoem+MkOWcVWftlGt5evy3cI3XRcfztgsIZQy
	A7K/eQYdz3HP8QhN+okm1y4hlrqkZgs5y1jXTQzq/S8ZhQpTxFcKrsbtkqPCszudpEMLuc
	KlBc1vVgu53ltV5cW6rj6ZlWzbkWecE=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=K68rqGK0;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf12.hostedemail.com: domain of enze.li@linux.dev designates 95.215.58.36 as permitted sender) smtp.mailfrom=enze.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=N7wrA77K0zeZvH5co7+V5zkvxNQ5xOh0bvW3mSQtKkQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795879429; v=1; x=1796484229;
 b=K68rqGK0lfCb9NgvAtrt5ncOfqu9IkWqddqsRm4tWExO0xbViXinrzAjqgKQWPjZ4ea3X2IR
 /4cfE9hxnlOAkp+vZ67dFoVJTP5Y5vrVNVi3PaQxPpEae7XdHf7MV3ztMSKb7GuR+hgdbOK4AOZ
 YqHnXOd0GHdL8nnXafzeepVQ=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id fd1042fe108e2622;
	Sat, 28 Nov 2026 15:23:49 +0000
X-Mizu-Trace-ID: fd1042fe108e2622
X-Migadu-Flow: FLOW_OUT
Message-ID: <09e09540-09b0-403a-ad5b-7f4bad125fd1@linux.dev>
Date: Sat, 28 Nov 2026 23:23:44 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 21/27] mm/damon/sysfs: add user_report support for
 report type input
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org,
 Aveline Noir <jm5905938@gmail.com>, Lian Wang <lianux.mm@gmail.com>
References: <20261124153636.91854-1-sj@kernel.org>
 <20261124153636.91854-22-sj@kernel.org>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261124153636.91854-22-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: C9EF340008
X-Stat-Signature: bz1g4p6cspqt7knabfi4o3boh3raq5ux
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1795879430-608892
X-HE-Meta: U2FsdGVkX1+AdYZzj9AmciszGrFs0etwqBGzOHQ+aq5MYdP2FBU1Nyb5NiL+zpe7f0knnuVkm6p6TyWEdAQUqsFB1oIhPv7VM+7J6QyGNDMcdd3DjKqjo/PNXapmA8+ElGKhF23gCJNE+SxOPPKDdx7xLCBsxx/QBnMjuDDUrEdWxGukhUyncR9ahkLCa2Rt0PaEy3EOt4eHDKyUnQIpUgMxkwtl+kPM9UfDZN1tO0gajtZYIdU/YAycylniiGNGOZzoia1ndKxb1bjnD3zbSqDF4SwoRDY+nl5vg4emTPKRxl66bAleRG/PRx3O4SctpQUehRpfUQpt6AkLoI+88jE87W3SawxcvukkkrMAkBDn9wPVrXw2czIJodtOpeErRysOVfOKyw/25/qZdUagg0uD0JBiUdAsTlQEGQwZEhzSgopgBO8XXbLtj9u4vHGWIYY8dyKEmuyIAzqoyzWCuQRMbOGXzadZtl/ZOZSOF2SzxG62c8N8Sfz+no1zsaOORXymoIfdi/f9yq/i08DmRgasM1WycHK1MbZ4/Ji2p7Boo8hR1vm/fN0Ffsn2TMLAFm1T7r2XapamwqRqwZcPYgsewFWCo6urxDcCaGaFyoGG20wNnt6jDAN4yhmBh8RdhPFntkpFmoA03TSNoz7ZmAnauAD1OIyqIjlW6hZA+vFj4Jtn6LJvawYKJE47cTCVYdf9s38vNUZ/3rAwBnfB50tvKmmn16bOduZwgh3JxoYGzbWXB/vMmpZVyXhji7w+QG+qI8sKm73d2ylMYpLsmNpuu60c6cj01d42ItcGhxsaEHLM3k01BV6JXoqH8SPPjSTVEIhjy3PXLri0VopyuPuvq4/EXxaAKzniLeIYPbCU5o3p4HvCI4BE1TD937XCyS/xNIrBQUEr1t3yekgK1offbXOyvf3HzQtWV+Hg+LeDEWQZm+fhNdI6tztfXG+I3yq3LiIHIaC0CEXMS7p
 Z5eCUJN3
 gLaDzgI3KdPnc9pe/jBNWrvyBc+YoBN4gia9+NuDoI3CAOMiS5T9+SKb4zMXCLB/zuJQosuFfk326x+h9bvWVmINW5i5UtFFjTrwY/v22B/SAKfFmj/PSWVpgQHcgpwvTwE5cCstEB8BmKG9suc3MS8TFbnXFLhgSJAB6WEdpVvV8xYgvzxUcS6eyyRxQItB1kVkKXBPPZvPxUOkyvfEZkDlAOsx9O1S04uE2ocY0xxQ9X31enIuOYCtkaDug3UOHAFnJgmoM+uMxpZ0s7r3vCkDTN5Wo/msJkm7yi1S6mgzW7Jl5p59XRup2vzFjCgYNMV5/RoseD8WppyzXoZnu3RpBYkmcqW4eStUsPROaZ7XLteg0KqzEcUtIm70y/wLeJjFtMdRsnwAwM+1PfVTuZKB2a+Mui+q/mRPjTjjwoymN3XshjQMuhP9RqRdY7X2V7yOhBXl5MywN1N91QhOPVnM/m4cubURXHsS43B2eFKKil5H+FAqX5ymBnsKkSmOYiArXUSnQ4HTruLWuDXAoQf/a89emg1WJ+wnU157teZYM+xx7qitLMu4mZODDMaoD2VCgejHyjEMeTwUb7LRpGE91wlFIqFoZ/j+Xw5+MPyStrC2nFD5mMu94wBU11xV+lSYA3ulRsO2hnAJZxEPgLypqOg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/11/24 23:36, SJ Park wrote:
> Extend the mapping list for data attribute report types and user
> keywords, for the USER_REPORT report type.  Use "user_report" as the
> matching user keyword.
> 
> Reviewed-by: Aveline Noir <jm5905938@gmail.com>
> Reviewed-by: Lian Wang <lianux.mm@gmail.com>
> Signed-off-by: SJ Park <sj@kernel.org>

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze


