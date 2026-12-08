Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C787B606A330
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 17:01:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbOhMjfo
Received: by kanga.kvack.org (Postfix)
	id D23B16B05B1; Tue,  8 Dec 2026 12:01:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CFB9E6B05B2; Tue,  8 Dec 2026 12:01:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C11EC6B05B5; Tue,  8 Dec 2026 12:01:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A04C26B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:01:45 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 300C9A6C88
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:01:45 +0000 (UTC)
X-FDA: 85521432570.05.3F1EF75
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 7CAB7100019
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:01:43 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gbOhMjfo;
	spf=pass (imf14.hostedemail.com: domain of sashal@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashal@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796749303;
	b=b0tGCQGFN89yeLOCnNJCTE9dQQmCLQO6Fr6VyXNRIlwYixaS6MOHVnCenUA2LJikIBvOyF
	OonT7uYQa1XfcSo9ekQ7ijaQlepQcYs6MtzWJPvjye1uZj5Gl7L8F8C1SWR2A7bkDSYAPv
	TbnAlAJMmGiOnXn8TMYzZiRWVmxpRwU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796749303;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AnJ/aNveWfYKn4W1QM519lIHsJldIbZznWrRA3XUGQg=;
	b=4QvhWIXtfWW6qYAmekyslT03Xe0/g1gk/pUKNIBbSBCnXlGIids9C/EvGnIr0BSHM/KeVK
	eunC+8FPhkL5C4hCaaasDA8642cfYvAyDCm32ypwcB+Agjgg0L6fZLUP61PqJos+PquLwO
	96igKsZZZa0fvAzMDN6BzqfVwk5KuVw=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gbOhMjfo;
	spf=pass (imf14.hostedemail.com: domain of sashal@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashal@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AA5A26270E;
	Tue,  8 Dec 2026 17:01:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6697C1F00936;
	Tue,  8 Dec 2026 17:01:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749302;
	bh=AnJ/aNveWfYKn4W1QM519lIHsJldIbZznWrRA3XUGQg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gbOhMjfoAah1xSTqKjOuSkpWlWiQ8+mVnq8GvIzT5Qrtf8DnWQTl6WI4v+KiV2zRK
	 N+2gjNRk9VYn51hRgUomBZyfwaTziecnfihDGswbjU61DfwcsCNqhQNyeD5xBkO+RU
	 D6s6huiB1lrJ3BovFKrvNIvlK1jTApjuOG90upjTgN2wDWvD/m9ol+OAVHi71Iy2sP
	 77/IHrIXNoeunLbmEk/mmnorpdHoZ4pCJZf9P/W+lDVtZ2BFF/ONhDKyvJwwkv+6BT
	 GvYUX3457kqmMLKR+j8MafjMr2vao82v61/dlyEDYwDZTDOBqCrEV8qOJ3hecV/C2N
	 SIrLJmESofmGw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Imre Kaloz <kaloz@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	azpijr@gmail.com,
	Vlastimil Babka <vbabka@kernel.org>,
	linux-mm@kvack.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Subject: Re: [PATCH 6.6.y] mm/slab: sample slab_state once in kmem_cache_destroy()
Date: Tue,  8 Dec 2026 12:01:13 -0500
Message-ID: <2026-12-08-1-daily-reply-0010@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206-slab-66c-v1-1-2eb068a9f5c6@certik.com>
References: <20261206-slab-66c-v1-1-2eb068a9f5c6@certik.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 7CAB7100019
X-Stat-Signature: rtyg5pki3y4iederx9esj9w1tttyaoxa
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796749303-540443
X-HE-Meta: U2FsdGVkX1/Xl1sqZFA8b3Ieg+LzHDpspgILxgnKax8Nmnc+2kMqPs4W7o90uHo+lx/33dA4248bSpvqjyzINsQoAzMyhuZFx+AYDP9JtpHuS7IEgAWDW+VJ+6vNhFu8Q83GPetcvxhqdiUrs8kH72nhPikw1IiarvvjAZCIDKMJVe8Ic9naigItA+c2M/nGvcmJlmpedLzEiBUAVrc5wH96NH09sQq990e1I91uQ36AMbK+2SpE4nWYF4eyY1OX08GZjrItBJXxAVAGW+/8z9JsWp/vcv7gELJuc4xmjqhdyOJvBAk1udaxGGDM0at7Wm/I0rAwrobwyizIzadmUrYjgENUcUW1Hzjz+PIQJ256CEJInMfkwEA5Dn8/AjlzLqar1oTQZyfIr31RXUSaFaA3siAQAOa1+asqXu67+8pp5uWT7Yvg7+to47s95VGDSk3NN152J4dwu7IKWVONLBP34VPSSj3a/+507lxkV5904KP4sUJgoJv1NneM9knhJ6QNIr/G4KNVxzY5Sy8trh5Q9PArJbqFfVE04+9cjUOSGgOrJsxh30a0+rInkff+vVoOfPn+AGOieQfKKT5k+XzTym0mmpzqPLLdbPzDTQcNRye1VPIS3/lWNLF5euHnT+5AA4fTiRilUt21Pi+G+Snx30hn2xrk96Lufew/Ye0MQoUu6EznfOodE4OsQfUtYWpIjwdkqLcVi6S8qh+pkyF4G5H5bZ2GPBKrReo/xWg+benJD3uuOZwQo/n8vZk5k41AumiFGjn3WQGhDZNMlMireRCIQM8Z97yWBomzHj9Y+LhQiXwF1N6RO29+1b8ARTPtiKjDlwIwfhDnvkpp8cxMLWJltwXrk2yIrJQl2DzMxwD4xg9wLPTw8LC3cFdF0OL84IfjokiMH4d/uHmzadAwMokPQ++gVjTzn53PmVpmJfv9Pnn6XHzhVqf9xJLSkB4hAfcXEG/f49H4jjz
 3WfZ/NBX
 uZDSVTFjEVnRPWzpAVTAft4VcUcIAvx5b1V/a4rptEXBYou0GpF7B9WiSuILrgBf8OCrh6XK5a2499inwLr9MrAbjSB4xtQ7YfmWdOnthUYJFR3laM3qAImhUT+7ZsG3hLu8TzFr/T+n/jl3gjVORVueHpHSLrnVI/xKmUHNEKMmZlmixlCLroVjG6EhgQtGuO14ah0oKE2gnnrAUgdxT+QNFGTNZJzeXJ4K/I0clxj5174wSmfQSYDGKJAk3k9pT35Eo52aaRdBrV4/hHbrhvz4IBLKAiwByeNwaviNGZ0Ii/wisDvAe4/0oAIINKdCmjBpKPqEjptiG9t+1pRphcYGEj5YAD8PJM0AX55oDY5Oe3NfRNPmUvTG2aXixIfpYqkBoFAWwXVvelk7MM5yykT34ZgTEXU43duBIlCtFlfl7lwEBW0KGXI/bdg9LK2IqLc/MqGUeuCnlIPG+k262jK7K/vbfooKQMI5n5RfigHcNC2Pu6i8UTe1xI4DCzC+23aiWPiRnaArR0NwGmNIQbJuaN/5f/Ikn+Yt0ONPGyWiIm/ArwQnd6ZaoPGDb+gp8mM+y14H3dAOfBVEdIC2Y8fjAhVykDcE0QEm2CA8qDPUoHv8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [ adapted to 6.6.y: guard sysfs teardown with kobject state bits ]

This doesn't do what 088bfdc0d794 ("mm/slab: sample slab_state once in
kmem_cache_destroy()") does: it makes sysfs_slab_unlink() and
sysfs_slab_release() test s->kobj.state_in_sysfs and s->kobj.state_initialized,
under the upstream commit message.

Harry, Vlastimil, could one of you ack this approach for 6.6?

-- 
Thanks,
Sasha

