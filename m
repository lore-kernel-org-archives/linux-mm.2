Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 08AC6606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 01:42:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNUMqr/8
Received: by kanga.kvack.org (Postfix)
	id CA7206B05B1; Mon,  7 Dec 2026 20:42:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C583F6B05B2; Mon,  7 Dec 2026 20:42:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B6E386B05B5; Mon,  7 Dec 2026 20:42:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 924476B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:42:09 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 14BCB80B6E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:42:09 +0000 (UTC)
X-FDA: 85519115178.30.8E86A76
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id 6DBF6C000C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:42:07 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="KNUMqr/8";
	spf=pass (imf22.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796694127;
	b=r3jNXFRWCW+Upj9jlc2sypv8c1KFJDryywEWJjJmJSx6cQQ/UGq4U7bSm+H+npcvKpy5NB
	o3ac/4W6140rGBRpyrznKbdBkHaQaBCs6E46jcCqCYOce7nKMg3Wz+jKz1AUkQO2kN0m1j
	MpNg1YmOXo1nuxueXj5/+uqz4jZWM30=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796694127;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fnGM8KsJ6mbpxwOaOArRr0FLPUcB2tzO5girsSgmXds=;
	b=YFUFHA99OWj/YsOsumdGyZ4yHLzoxHZlvgU2Vlu2WXzABfLBPQgusJ8T1YFw4VUsLcygsn
	v/bfF1wqXkBR3X8vJbMvZwMMQDUjGaVsjrlLRXh2kOyHSalKYtzHyLxXs3ySEQpHTdb1dS
	08jXFVy+fSgjhLqjGCHxSZGxbGRo318=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="KNUMqr/8";
	spf=pass (imf22.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C4EE860CC0;
	Tue,  8 Dec 2026 01:42:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CF941F0092B;
	Tue,  8 Dec 2026 01:42:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796694126;
	bh=fnGM8KsJ6mbpxwOaOArRr0FLPUcB2tzO5girsSgmXds=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KNUMqr/8zMU1qDy+6X7qtj19fdtu1d/VGxBh004mDRiS06yV2mPMtxGz+QF2ZNWBl
	 ftf0QrXcKxfEOzMSC+PmPf9TmzmvdSs3RgTQV7PSK+TxQ0CP6MHTDrFJ4iVtoCznKT
	 QFfzRSHgtnUZL77iA1HyUm9rbRZj/YBBcpJBZdNbhJlk0oYcpd2O8DOzBZ8omZ7Tyy
	 2NmjCK7DRwswhJS1NpgHNzjqc+HgAp2e83nm8T5lft+Q38AuQxhYD0zOqmbwFjBkbm
	 wRVYWYuxfAqIdQ6wiKmozDOcvEOoWTr6H9s++vnlc0sp4jOl7PepshMt1sm4/MzTAd
	 46s4+Bw1lJxeQ==
From: SJ Park <sj@kernel.org>
To: sashiko-bot@kernel.org
Cc: SJ Park <sj@kernel.org>,
	"Andrew Morton" <akpm@linux-foundation.org>,
	"Ravi Jonnalagadda" <ravis.opensrc@gmail.com>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [RFC PATCH mm-new v2 1/2] mm/damon/core: use pfns covered physical addresses for eligible_mem_bp
Date: Mon,  7 Dec 2026 17:41:47 -0800
Message-ID: <20261208014149.94211-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-254517@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 6DBF6C000C
X-Rspamd-Server: rspam03
X-Stat-Signature: pzo1a9yazfokdkyi35gyusxzrhz14z7p
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796694127-146816
X-HE-Meta: U2FsdGVkX18LYlMosrkpgEpelfdpVWFIf5PzBeZnedZ2GnCJ9d05JtJs0iLvjsOSn645Vg3L6M6JnHgY9IDMazLJ8oL5ZymUXf68mSqPVYqK4jTY4oQMbX25SNBccEg9YLiSTLCz7OxHEm424xca9rPYRBihnxJaer3IOW8sp83QT5qOrl4xUcl/xIiD3Z2L2YdhjgQj8bRSKRsgm4D9idNVa+WVho5UVy35QpyAycM6AEKXl56Sd0KpDxp1/C9TlYJgQ1OLN9jbPYAHkAQcgWHPz2sbw1cxMf36Aw2NDckhBDeyL1IJ9TRybl6OSe6QO1PzqeUI8mvewSwPdLOGGHw0KXAKeiqvpy2Lqy3kY6x2GZxr+Az7iGy2c80vK+KNQl964hpVcvdvC9BAd/dZL9DgyYSVkbbRabd48wDmGhkqbCkjTH+hV4csL9ZZNrLsvfDkGDOocC49hdB5UNNWVtj/5SbGA5ISGYp1GrfTjSTcBCwk4dzL2E4bA4wUGLACqOdKZ1fuOnPLuxRkouzjXeJc09eNrAq4UdSKRMXnrt4/rHJvAvnbVZ5cfWtsHv4qo2UjYssMsyw4by7KoIA4R1WN4SVHGoFP46n4CNipG+XeCG305Ox11UHGmPu/+1fb8C/7t1+w79ufuVIcLVHw6qlb4wzl64+lXosTucFiWBkiv35m/VMbFNfPHjngUOK28K4yt2oYxRJyWAfOfbAuiJ1xCAZ9vPueJuQdu5CcE/EhVHBrYbKHkmpazLdm0hGss64oOhneQcj/4Y/zlhaab9dYzq63n1/D7tEy0EmFDe8YXTrxxXpz7inaol9+nNXdB+6cSKmVzav9F5hUh7gn5eJr6VKYcUY+wUEsCbigCy8B0u46dXivTYZTnDQdFUIREwPZA3E3au7LnnDpwPlq8DWOhN69AUu+JqGiHqyJNYCa0VgK4L+tEXOpmJC8YUSr++oUfbcV7Ft3K5TkBMt
 x99TG4at
 k5w27Q9HDNskYweED8hb54XSEi76/j3/QsGM/KtOh5ahA4iqZHHjdBLyrI2ewFawrU0VQIJTQOOWYi+BbQ5IJ4fTwvCCcxmC/haDBNca5yJj/OqL0DSYiuva1mxzBZPYdiEGcwKQrg7dR/0pFTVfUI5bwJqJX7nx+89Kgl19jwBVRuNIqqiMnmlau8Xt7Ap4H9ETtiE+XEGY6ohEh/KPCWQcRsaKs45QPLqg5GEHPxsluaoYLox1ULKqKCGuODWaOrVmvW9pSEBEWgQkvVNFfgOGUzLXM50q0AnstVHz9kgh7/8MlrSKDC4w02HpgFNOpWf/Y0FxI5JiOpatlHOIT1Z/xoFXd9oWJISoE4qD7z22yeUC/idIC7BzEdS0vCI3DV1M6Ectu9hJeKyOaZC3AMxsGYBtBUvdmUkhDcIfV6tk9lcf/9tAErZvOGrewms182+VEVcxjTDIgQAtIIbtNaGG/xZWa+y7PT2WQjbEO+3sCNG4qHZEl3ftCm0vnRpy0Ok4iQoXfcksh/Dirpds0aWzuzkAHOJm8HN2D/l6jpvyW+dIbxrAVOHx0aXRFLB6FszgKmunyfyoJ4BNsrhtWpg2uR7ESshOpWUrTtxEg7xX+wpOPxr6TN+H8L2qg4tBqOHsrQsBZGTq6fiKMepPJGpypzDx8HLHfmXb3
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 07 Dec 2026 16:50:56 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm/damon: commit message misnames
>   DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP
> --
> 
> commit 45340bbd7001d5e0eb11da5242161ae5fa7fb988
> Author: SJ Park <sj@kernel.org>
> 
> mm/damon/core: use pfns covered physical addresses for eligible_mem_bp
> 
> This commit caps the physical addresses converted in
> damos_calc_eligible_bytes() to the maximum range representable by an
> unsigned long PFN, avoiding an infinite loop when phys_addr_t is wider
> than unsigned long.
> 
> > For DAMOS_ELIGIBLE_MEM_BP DAMOS quota goal type,
> > damos_calc_eligible_bytes() walks folios of each region.
> 
> [Severity: Low]
> Should this be DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP instead of
> DAMOS_ELIGIBLE_MEM_BP?  The enum value in include/linux/damon.h is
> DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP.

Good catch, I will fix in the next spin.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261207153830.92070-1-sj@kernel.org?part=1
> 
> 


Thanks,
SJ

