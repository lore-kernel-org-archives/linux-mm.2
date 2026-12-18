Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5A10E60A262A
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 12:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hs8nBh6Q
Received: by kanga.kvack.org (Postfix)
	id 4CAEA6B05D2; Fri, 18 Dec 2026 07:53:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 47ACB6B0626; Fri, 18 Dec 2026 07:53:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2F46F6B0628; Fri, 18 Dec 2026 07:53:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 0595A6B05D2
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:53:27 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 724A6A074A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:53:27 +0000 (UTC)
X-FDA: 85557094854.18.00FAA64
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id E3DC1C0009
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:53:25 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hs8nBh6Q;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sashal@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashal@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797598406;
	b=uvFbxKJrCLKFzngfu3iApHA+OL3L2PXeaPafXQJSRC7MZnLU7Z6H+HtYG8fXZSrAP1dGCX
	ck7A8pNiNS2AZR9LFnLSCrkqkfj8eXyEPgmXpsVUEL98KszYspBsm1Tk0w1C8QyxoME0kB
	i+0Q/2tellwUksunSfhiTXacr5RVUKc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797598406;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MDXrVot6GJtDvrCKK+sTQELX8gDBpBNi4UeJ4jkPScs=;
	b=3dIIyIy1CnRYI6p0K++JUHTuIjf0aleeKhdaW9grQtZnIat3eJk1+3ipUAK+gQiPrWVKNR
	7egI6laH9i5ALT9xpsQ11hFfHbeLelO4EOec1tNKQrRk2ASi3ey+SQ7BIUcSJdQUYIWY1j
	V+LhBXBbGt3akri5hVw/1D+rtqQpgUg=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hs8nBh6Q;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sashal@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashal@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7F2DD627B9;
	Fri, 18 Dec 2026 12:53:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EA541F000D9;
	Fri, 18 Dec 2026 12:53:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598405;
	bh=MDXrVot6GJtDvrCKK+sTQELX8gDBpBNi4UeJ4jkPScs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hs8nBh6QqBHmixm98DWqUjcft6E4mmmMZZphu74IGBl3eyd3G/lfWTkWqplRqYv6n
	 7tASk49EFQ5THxJyt1+/S+elPRXMZL/3OSQMui4KSVWcNNi2sSHetwi43dgX04NFls
	 fYFk7Gh86QoskaNYE7psSKusRDIiOA4QahHQ6eztlXZLIz0bJsyUiUJ6Eiv9c5/tVo
	 S6vv0JD+HKsiI11dgSgXLxy++DmvdZvelF4KycRvj2L+tFDDSChgrrIIPlMGr+S2Ff
	 F0UlqbR5sdChmnkZI4dGhuLdB8LNF6P/eQxDCYqrXmE8HiGxHGVpMsjFoChjxPlV0w
	 a6VRtnDT8Vj0A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: Re: [PATCH 6.6.y] mm/damon/core: do not update stat for core filter rejecting region
Date: Fri, 18 Dec 2026 07:52:40 -0500
Message-ID: <2026-12-17-1-daily-reply-0022@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216151048.119837-1-sj@kernel.org>
References: <20261216151048.119837-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: odeiw7a5uiykmofff3acziganmt5uiwg
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: E3DC1C0009
X-Rspamd-Server: rspam07
X-HE-Tag: 1797598405-424478
X-HE-Meta: U2FsdGVkX1/iq4kRVPmdwox4bUOVaHf0o4tFLZ5OTyloqMZ/NRVLFkRHpjAIvx965J7p6o1K5JzuXRcUNV0Bz2JWnOjWjVr66P+S1Oqt3iSXwBaOlv6qGF23Kz4M600g++cHoeFnBreEdDnDJk/2Dk2UYjzM+J8s8CowEfX+4GjJScGAG4FiDeil+4RrcH0vypvoQqExGopMZ0u9T4Fs2ek/lclGx/slK6G/72iw299N1HhnwPN0qRWgf1/rQY6F07gpUN7tbGjgHZeHZ//Tvt4myLHRPQ0SG8WPDl5bTBg8fa/qIETxdfvP9OrBKFD24I+oFes8AOwPqYKgXdkgbvGB57edN/smirE2MGVdrV7R14snSCcgS0GAITMqrILqXoOmJjTTEJfEhCu66D376E5j3a5ifUO5BYMlm/qzeGFs3di16pLFrsSLVefaZmmzVK39NIB+IOzxd99A/JJB6vT75dl1NyewF3H5uKfpRgBli9653RVty+HOac+J/ASFX7slhy2Q1f4dZLvoVkpVngop/lhTfGzNxND3oBcp4URE/w4TyLXE+n0Sb31HC85lBAUThvHidu50jucn6ZcYWOSsM0l6TONx/Ivyc3ZIhMv/3J21bk2nd2FyJEq7UaFbo1fMyl2P+5L/HFajC7DsZylq7mpOcVOgXW2Ao7m4D7Q6AlKtmSmYFRAqW67+1vKLBEtt8Gd6huIpQXWXj9YuWA2MHCaM1o71gnRUQCyR4LuPYUymbSDCq3Sc0+2T1IPzJAz1HHlezzS19bwZPgjT21FlPUtIwDMbcLM+O3U8LFMrryefTluFxrMpg8tHe/y7X0cQI0Z+IDDL2P/6syrfsvA8k9IDwYB2C8AiIBNX6Q3J08WGs94V2b8OnCEHxWeQRbhVAs6x6MEBor11lRXnBiSWz5aVI5pWKJKCYiaDmK+qIt/nGPgEbWJ9ajNME8T9/5ZVf4w+ezmzyIQHZvh
 RJ6DT+Ip
 Ea9r8y8F+qgj/ZSzxcJ27+x0NDZcnC80EZRcDZrpYGh4L6TDfQ59PNu1Z5D2sXIGKIcUAf7jMbzeQ3rfZfXG6spU3cYO+3SXnH8XGakCRyZLALdAdEi49Swl0mLFqWSb53IDcg3sJ0OucjtRqr6Rq55hTXhniKyzdVhi9UKG+YgO+nuoQbByTPAcHmffmNN+NyQcBWaUV53TppC0e1k9/Ec0hoICmGrZIPyGjl/i4J+mlTxW3DgbSAW1Jwsw//kwrXTXrS4S7+CljJoemysdbW5ztok30oSwEugqzQIrdg+10jxRrNv3IeoHNMZP+CE8bHVx9W+GMqFSTNznHJZVZ5o/HQDsOMQz+L9wFqJC0RbKn3Os0eQbwEnfkYDtnigVXNM9D2x8IZdgQme+LGYfDB6T/aNveiReNQdKWuv4K88vtc4/CccnRBNV0qg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [PATCH 6.6.y] mm/damon/core: do not update stat for core filter rejecting region

Queued for 6.6, thanks. I added the upstream commit line; the mail only
carries the cherry-pick line.

-- 
Thanks,
Sasha

