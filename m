Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF3E4606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 08:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jU5S9fGY
Received: by kanga.kvack.org (Postfix)
	id 07A2D6B05B3; Thu,  3 Dec 2026 03:29:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 004A36B05B4; Thu,  3 Dec 2026 03:29:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E0F336B05B5; Thu,  3 Dec 2026 03:29:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BF9056B05B3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:29:38 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5D17F4044A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:29:38 +0000 (UTC)
X-FDA: 85501998036.12.DA7E831
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id B31B9A0006
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:29:36 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jU5S9fGY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796286576;
	b=0506Lp5PcQJ04ZmnYwbjLpXnhkMsl5b4kmAWGfn3zeCiiyKW4ezoSfkP0QRRNtsCUUfY0H
	/T+3giD2d90WplJBI0ZkjnCCaiKmCDOKTNJiV/Qw5tU8P3kH8lYdef58f61xgjQ79WJ+gk
	JqHeOzWAcxYdfpG1B1w6BvidF4oqgso=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796286576;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LQCmieAlRot9LmGpeTfd/TIuOgEPDmQ4EZvMbFyOdoQ=;
	b=YOH+j1ICWwkACotLRCjUHPOKqRp3TJnj9ssyhwnIiZRKkNDR5JqLh/tWXOC4TFuP6ncTLa
	5McJ3QjIoZUxP5UVsS46nDfk75QVHZYMoCHvYgvQMhxa3KeM4Pqs5WDmhGxofXBd/worUR
	FH+OhXt8m+FXcUdIJhMQim8mv9CHCSU=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jU5S9fGY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 044F144FD8;
	Thu,  3 Dec 2026 08:29:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AF851F00896;
	Thu,  3 Dec 2026 08:29:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286575;
	bh=LQCmieAlRot9LmGpeTfd/TIuOgEPDmQ4EZvMbFyOdoQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=jU5S9fGY1oe3MAIhe5rbbp1VIzZ0r9vI0pNozIXUXBwnMGf12wFOJmkxlRjnnDno6
	 Bj1BcXvx4HDpkJ3PtrN41ZrCjC0T8BSG10j0uwb9cqc1IaqFM7ylPpLAQFoL7xILfU
	 wvjvu8UidORJFnJNCcnU+9K0Lf+/ypJ7lsdn6Ra8iPI1QXJN+X1yZSubo62DRG++YE
	 jmpHp4+M1w4n7KGQYgENugR8kGUZ3ilxABTXwZAG51yVK83ycOHGrbvyupMbDmOksf
	 TNpH/+EKgIb9+go3XAd4U9ovyrjhtEsVZ+P0ei+dwnBdiowU48lpfQuqpIyHOKzLy9
	 mxxf+HYmcv/eg==
From: David Hildenbrand <david@kernel.org>
To: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Elkin Cruz <elkin@google.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
 irogers@google.com
In-Reply-To: <20261202200056.3555477-1-elkin@google.com>
References: <20261202200056.3555477-1-elkin@google.com>
Subject: Re: [PATCH v2] mm/huge_memory: check VMA end bounds in
 insert_pmd() and insert_pud()
Message-Id: <179628657181.3584.3078051459903025522.b4-ty@b4>
Date: Thu, 03 Dec 2026 09:29:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Stat-Signature: k8xr44efjtjduc1bsp95ce83shtk5txo
X-Rspamd-Queue-Id: B31B9A0006
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796286576-793074
X-HE-Meta: U2FsdGVkX19JOpN3QNwnFF1soNY749UhpeMB1wCl5mWwt6Py10y1yVYNQnaW+Wo5BKiaRlWsKl6ZYCyIaEPI9IYiok0CVHQqfz+k9jMIoDIPaDVIkdkHZzC5m1j166WtN+rGP6ipUCP4cSd7tHdJmfd7BlKwPkPfFnWuoRi03ShLNAyjsgX0ER0w1xAyt3EsnXW9RmUyquHjD1VIDLviOoD3GyvbvXvKwL/mXxZFMwkzQCzxVulfmTq+ZHBevEFZmsEeqcedHRcZnhB6G6Y6Q8Xc8a+SAi2RDWM7CrcqGksyiv1Ug8ua85YTNrf2qi/sdFXV4DhEx1OaA0Z5YcTrfMRWmQaOchvzFtInpgDHI2jJmtNRASVc7CaGRSNARc2ZW/SzDh/Y3lzp+fZG5SzNSVMK+MfYmZwkhEo0XslaUYrLFOQIhZ05bC7T/9WUKMEFVwhV7lPOhmSvenLO/zH2yKGraNrDswUD4WbRcZ19FQTf4ls4CrvSkQoGBDL72yefHehPs1HnpiBbUAViGJ1z6RpLMRnLrKqP0d4gNckznlphwnO/x2nXQXTEhhqVhHDXP3SaDck9fL0xdN4CummsujoxuB0EM0CkFLSb7dn3wbCSf1VfepttjAvZH8dQgh239YUksx9wM5KOWt50v4VJssPIj099eff7kl8a01zKybGaEJec3al1kmZ2hSXleK/ENh+rA4PoyFs0ZKm/SP/W80ybNpRCSI8Vp9AzM0drhlI4JA9zWfBSjrGt084h0uduyT3wBwFUngRb4isQ0geAPmzeLAJz9obzEtYmflRCrEQRi+2eW7aEdiwY/tBTK2S7ykPtzVUcdYPpr5kPuKcCbbT+sXKMY0gDLS3VzaQrXygdCeNGFZXmCmaFZRWaU897CdEDNdmsTdlnrx1NotiGFAVueC/uBfENMtTNPL1Jw+GRpACKEKYzHI89x8PHNmUO6AEY0zG6yJnC++0zRpm
 ia6QuJZG
 PCo/+CI35HLYo8qN6sHQahdxcJ7PmHRa+WfTjcQPO6hha9x12655AgzGLu4GxGtPt6xXYL7h9TbCxpMOfQJY4jj6VA4tgL7ESA5V3WYObHK2HUgMitwSCvT193vB59NShdDLlNLQ6IZRzzdV0pRnT7ZZ2FWBkpVi++mbGIisU/3DK2cAJTejoCvTZ8mqStLUmnmU0pH1LM7TH/9PRaqIa46y1ssMs2YhaExGXiuHMlcSERXPP4ugt6iwCMNKNujf9nvGnQtGsCcJfEwEhyhMor8TGlmykjvhpO6AP4BdqbUCYRWlJfZzjYcSwJZU6Cp5gbP6eEBJhzro9WV88RVD+AA6zBCYkORNkTXbt15xy4YG5Cw3IJcWkuSsyE5uA1reLYXrjAimCfRODwgEgpVPfpWPeWNHP9p1kzKKBP51XpDdu3W1O/xJI0gz5ILsm4Qo7pLYSKMQlPZIl0R2ZRzC2UOkChttnNEBNucM/g4E3rKlCiNeWmzuMoqDPfxk6aTgQ6tMqUe9FVM5i9lo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026 20:00:56 +0000, Elkin Cruz wrote:
> insert_pmd() and insert_pud() currently check only that addr lies within
> [vma->vm_start, vma->vm_end), without verifying that the full PMD or PUD
> mapping fits below vma->vm_end.
> 
> All current in-tree callers already validate VMA end alignment/bounds,
> so no existing user triggers this. Harden both helpers defensively by
> requiring addr + HPAGE_PMD_SIZE <= vma->vm_end in insert_pmd() and
> addr + HPAGE_PUD_SIZE <= vma->vm_end in insert_pud().
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: thp-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/1] mm/huge_memory: check VMA end bounds in insert_pmd() and insert_pud()
      https://git.kernel.org/mm/core/c/814f1a29

-- 
Cheers,

David


