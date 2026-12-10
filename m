Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 14098606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:14:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fE4f5g7D
Received: by kanga.kvack.org (Postfix)
	id 18CA86B0669; Wed,  9 Dec 2026 22:13:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 13E0F6B066B; Wed,  9 Dec 2026 22:13:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 053A76B066C; Wed,  9 Dec 2026 22:13:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D83496B0669
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:13:53 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 6C69E12061D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:13:53 +0000 (UTC)
X-FDA: 85526603946.15.8F041C8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id C4BA740006
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:13:51 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fE4f5g7D;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796872431;
	b=ntZbLaC4b0AEBXYPt6gmMCJnJrU8r+Mx/oRPha94CQJPXUT0DSgg4SvTxEMeI7RE6hwLmc
	kG9iT6s321n/rYSo8Fyyr2pVnPIlTIgL9yi4xhDsbHNF2QlbVlV71BwcHuswensU+yvlZ3
	vBtsy4otCGogWZCPKEoORNgG7Rgmjgo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796872431;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rYhzXlwWA1CMbITkX8XB4uZzbVFKDHrEarRmCuxlLnA=;
	b=yo+te12UVQC43VLEtDhPY+83/DYoY28kkxouot9nEdL+UrEmTOGYFrXk6mu+sFQuhbgczl
	s7xFDOJJ9NPAzyt4oegnXMApCcOb6qY6xcGdWRCei5yQcIOqvpleURXKZ94PqOvRZF0B+C
	+ycVRHGVEUfhrVOU19ZPnaRUKq59guI=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fE4f5g7D;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0B49343EA9;
	Thu, 10 Dec 2026 03:13:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A80B31F00936;
	Thu, 10 Dec 2026 03:13:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872430;
	bh=rYhzXlwWA1CMbITkX8XB4uZzbVFKDHrEarRmCuxlLnA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fE4f5g7DUu/smkQUa1gnWvu31lcDu7JB9vhhjfVloboJowHYSNrFE9clImioFptgo
	 SJjSWB6JNC8A7J8Qo3uEWPNOwn+IVUHocrBM0nKKtlq5kfis/XI0DNinVdyGv59RET
	 JsG+oXtbLA5YrL4BmfN3sTt1ESb3Nf54De5JLXUA5F3luMC2ER8KQnYNfF/Ezgmz5V
	 Cb3b514Gx2PmwMKB5tbzI6caw7oX3CEpOdELs2jSWvHVgG6fyQfkQYJw/O43yGvdjI
	 xk+TBVlmug5Id/04UKVCdc2tLRe2XTZdxVzAq+T+g2Y/N1GE46G9tu/OZ2Cf/rYUDv
	 qVjORTviVE0RA==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 2/2] selftests/damon/damos_apply_interval: handle early access_memory exit
Date: Wed,  9 Dec 2026 19:13:43 -0800
Message-ID: <20261210031343.95380-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210021206.112209-3-lienze@kylinos.cn>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: e3xen83mnc1xfa4w7u6c87668gqw3ujz
X-Rspamd-Queue-Id: C4BA740006
X-HE-Tag: 1796872431-91999
X-HE-Meta: U2FsdGVkX19vn0lDLNsrsogPC6yL8x6mph2ayETDwMNlLQxjPnPis66k/ecXU00ZZAUlsNsFcN0gsemitAhMmuzNl8P1ww1Kbkl/SJmp4u/NJC1DjxEpSWEQu4d+u0wpbIRSVxt3X2lqlOkv+GRU+obcN507nIGfQ/Jn58VMfsRd7ezpqg+2Y1mFaaWg4/WIbdzzlyu2JS9Vo6j5k9ajwMDaMq0HNhsMIfcx3PGG4lSeIYvCfnn4Z36FmOwtf92TMKqZ2XT67iLKXqmuICUF3uA2Eh9DR69f5hk7w2aqqoX2r/UKfiBcJfyXpuZIKigNVb+XmnB4i7tAEwjMwuj/x/CgK+s96pHYIj+KxWaL5KsfGIaucQ4T4WKG/rLJPWIClHlzkO1Tn7Ukxya0uOwIxLmdviUAYhsNf/K5dY39igxHx1G9X3t87jvugESJaos/vCExlFuxDzqFV6k/ZysleOuvihAzDtZQUKEiH8a5mYEt1CPADEsSLadMI8zE+O84MZoBzj8+jcyC6IDfnIHgr4z3sUP33JDh7K9+QaeB8kCf0Go9r1ppkOjJ1REeCHJ3iidU5IgwkExCi0zgd3W4svfAvKlLTVgbcdlikk80QoCW1M5EhEuPvqzxPREp5xFf5cPZtqIuP9Lbyiqh0grjA3r9VI7AFBC9p0zM69W0/WHJO2p6vLdw+Dn4lS716qgZ8WLBkeqOY8Cv/GkJazlwMGi+IqpxNJOJgsXrBQBbCTRWk8d6c/8NVuHSi8x8PbY6pcimXgZ2U+qa4TXQG1dP4xszZCgc8x++7lw2+CgnZp3TB2eJpMzTX2B7K8Cvl+i25MvHTtRQFQBeYapo7SWzFrniqCWkiVM+dShch2wr2Bl72d6aFd3uk2ywEe78mhWPhgCM0jciqEyuPIfoUz+YqySzg5f0n3vpWrfVgAtvgT/PeS5F4IHSzPMXjs/CNFrfsLOsHwU2ow75HoYXW2s
 yFJN7TRw
 ekIfYjT5poap/xu2lW1FQeTjX4XLmj8Ye2Jwvd3n/yudNmrptlX44LhFepjRIuqtCHahzpImQtKPWPLNLdaJJecm9H3WLnL2hfySahFDDTO3dbIgCLcsz3zSNff5SvgNSp9Dg9c9OibEIJeqkzwgA3qM0GDXVD9in8OTiiUbuWgrsd6jU+kJ6ypY3Nx4qvrLoH/4BD+A1CRqI/IsuveVIzAAUHshaYONEd8vPnK6xxjWAfQQaC1xeazZsPDI21xtDaxRY+H9/UDX3GJm32bdVs3mCrkAThk0BWvuT55S4ePJDL2CGLJukpyqeyGS5jnbaYYw0M/9ma1LKN9ACYX9mVzVQCO2YMlBQnzAVYy4gYi3dFHb6O+Hf9jCEpGl3ay1Ma/KyzZtC2qEx0rEeUHto9N1FjMCXu5BPYm0Oug12v0qiralMyoIWtOs6RrKrO1s52mk02yh1vzAlMFc5pSQ89sL/nc8TKftvvgeArhO2w9zLg77BRuLxj5G64y2xJRpxxmX9
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 10:12:06 +0800 Enze Li <lienze@kylinos.cn> wrote:

> If access_memory exits before the first update_schemes_stats(), the
> schemes' stats stay None and reading nr_tried at the end crashes with:
> 
>     AttributeError: 'NoneType' object has no attribute 'nr_tried'
> 
> Skip instead of fail when any scheme has no stats collected.  An early
> exit of the target does not mean DAMON is broken.

Looks good to me.  Thank you for fixing this.

> 
> Fixes: ce7a2834659f ("selftests/damon: add a test for DAMOS apply intervals")
> Cc: stable@vger.kernel.org
> Signed-off-by: Enze Li <lienze@kylinos.cn>

Reviewed-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]

