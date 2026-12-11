Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 84DB2606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 15:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I8+7n/VW
Received: by kanga.kvack.org (Postfix)
	id A73B26B05BF; Fri, 11 Dec 2026 10:44:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A24A26B05C1; Fri, 11 Dec 2026 10:44:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 913126B05C2; Fri, 11 Dec 2026 10:44:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 771486B05BF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 10:44:05 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 142331A0782
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:44:05 +0000 (UTC)
X-FDA: 85532123250.05.F9BEB0C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 6C57DA000C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:44:03 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="I8+7n/VW";
	spf=pass (imf15.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797003843;
	b=oJZRGkKOeLM7cQ8q7V33MwHBhlhvppAzHLEQZ67vbIDKZpCWJ6aa71ioTdoiMudvOr7nTt
	qq8zfpR9CmdffbtOEofmZC4jAbZ6ApaouSynGw1w+pZboeFdMvQaNGlrqsNCtX8v4kDwVx
	7sTL9q9HCI/K7zCh3xWWW4mYNCZZGj8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797003843;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lB47WfL4tisONQiYFSg2edI6kc1VXCZuuvdmNfx49xk=;
	b=34rIdi1Z+/E8Fv38cZcaYBH0DFYof2hf0VPkRCIP1s5ikRJGYA3QqC31d8VfkNdxCz+ezj
	1bPyIV7jkn1VarHZVgyCLOMmV+31Oi2wpOdKf/Sw1qdwOQiMint2iu6WPCAOFRlvhBeIKl
	qcJvy5+5Jmjuz9Kjql1ialo04QE5xXA=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="I8+7n/VW";
	spf=pass (imf15.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D680D40162;
	Fri, 11 Dec 2026 15:44:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A2221F01562;
	Fri, 11 Dec 2026 15:44:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003841;
	bh=lB47WfL4tisONQiYFSg2edI6kc1VXCZuuvdmNfx49xk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I8+7n/VWgVDrJCnUn218qWvgDN3k1CtHZpoexuaikIFtRf8xXgR3npqSxIigknhqk
	 I4GlQJz+zDeRkFtFviAwMrz8WexZBCgrlpf1ighmprPXP3qxTWRPyKnDd5cFw18z/t
	 hmcqqd74sCmkWNa7BnQr1nvPWq+BP74zVvfBhfyWfyvbDN/Fml8C/aVZFu17yRrWlp
	 skGT48tN3Tda8aIEwfLd+FtILs07a0NQ6u9QmxM1El2Dm0DMe2LlJNZwqCcZb1OBOg
	 QQKQHDA2H21ZgGA8Bd3h6YFjYScyqYuwE9/auFO0TQvs7ZNDHiB7wvtCTbF3pLZ6sU
	 SQa7qU8eIVTIw==
From: SJ Park <sj@kernel.org>
To: liujinlong176@163.com
Cc: SJ Park <sj@kernel.org>,
	Enze Li <enze.li@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH v2 0/2] damon/core: fix 32-bit overflow in monitoring calculations
Date: Fri, 11 Dec 2026 07:43:53 -0800
Message-ID: <20261211154354.25660-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211032853.2078847-1-liujinlong176@163.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 6C57DA000C
X-Rspam-User:
X-Stat-Signature: f8pcznq68cf1iqwhpgtssg4cggytmc64
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797003843-98221
X-HE-Meta: U2FsdGVkX1+GBm/5sAgaB9bcshULJnDTH43bHLeBWzTfrQmX+NGvQA0jJxkdqJjM2+OykKr+0Md1BM7KeNn9qkKgmMSTil58aRBUZYKvLwR5XBk7m8qHzuunWkxjx7LK5pp29QnkrhOhRJSFNyRGPxMudDcqQRz0fjmeDoTgQb1Rm3FQ3gh65c7pdUlZtgVrR+0Wc08O8AGdaKMajTJhs9Mhz8v82fS2QGba8jkwXJM5Rp1XRSlrAugHpTmdFKY02Isz1eG5+zTxYY3RZEhx/sOPMibJgnyuLvJcHyaFIMkG1b1I2Bw34B6vA+S8javzVfsKqmT/6wpKwRhcsg2VWkKWGTaC9/1BeLfoiquw/L5JFgK8hM6ItdWoUzYTljdDjmLU+D/y4AOgekEqoe41PNkmvBWbCZiORXidrKpwtGdFJlba1noR/143MZ/52H/poWX2sAVIHads7E5E9Q1TMWvDLhG6xbf7Yj16tsDSjTSMENxfdcgoKE6O9P4SLoaPZIM6jYuVEqUtwyISTHMbif5UQ6sBY6FJDerKEhLWhcPKHkTH3Qln54C0WUXRa2zzkXCQrPsZnCbFhI+O4Mm/Pk5fq0/8dFrRPVCkbJZucV4scOIBgQUJtXlaTo801z41krQ2hztA4nq2LwQArFFxHLgC/H3ff6bSnxLWiG3j4UiPpUTLyLS54uPt0Bd4h5Jmx5RfDbDrqO4rXQJzLJMR36e0pV/Cuof41PQS1XYBk+Ct8K1dz1xfqEXWIo0CmEVNLA5qMh0wWOBYp5v2DUXwyfS71moxVE4MmIp6eWVVOCBFTFlSw5YueD2aiBNLbSiLrcd00cDKJ4PAFYyuoTvT8kWZ03yMyy2jeg1B81RLRPHf3gJFnnuaX9erfcRIRiGPGL+aLZ86p2U95Wa2SstoRaOaPcx5/okChaKbniB6Cu3/MNVNy2dCSDexXombBks43Th716PR/jPPCo2qBeZ
 LcXMwdET
 PBZEGu+rgsFT92xrZp0ABhYXSV2Tq/dLDZ/gs1lJcYoMzrJAexK4lJHFKPJs8mhar30BnqMMIxqCKCe71PLwnVanc+L/GSLWJGpuPNdawjs8mU86Lw2v1x3M0vuBv7nhquikPN8tKb+/vEfZxXFb4eOd1CMmXV2/l6Y/D2f6kquPYDXo9oUl2toFVPQAgxC5sLgGfVT+mlirvMBES1brAE2ptTD3eqHRspPFsNQrp+BWEqnREtwPWAqoOJWWWruuMJKEr9B8dmHA8yEpAJ+iF16eXEQE7XUbeY1vBT+byBq+ix5iR7qhevEijBXCixO5dh9Q28ZHZgUGzr2cmkVrSrehgOz375yKJ9scU6hZPVOYlB/bxbOKpaY2Z0Z8uq5fYzxbknWXgzftqJrdEifY/JKsr0WrxEhDjLnoVS+1G0LX3sYwQyjWx7qWvuPMSVJoTKspaS+JQ1IE7eZMPYq1uwSsjJWlnzLIOQDwR
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 11:28:53 +0800 liujinlong176@163.com wrote:

> Hi Enze,
> 
> Thanks.  I rebased the series on the latest mm-new and reposted it as v3,
> with the fixes split into one patch per overflow:
> 
> https://lore.kernel.org/all/20261211030914.2026084-1-liujinlong176@163.com/
> 
> The region merge fix now follows the damon_for_each_probe() loop.

From the next time, please do not post a new version before ensuring the
discussions on the previous version is completed.  Reply to all comments and
give people time to add more comments if they have.


Thanks,
SJ

[...]

