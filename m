Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B628C606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 17:19:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=An/vPzuX
Received: by kanga.kvack.org (Postfix)
	id 66D0B6B05B7; Fri, 11 Dec 2026 12:19:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 61AD36B05B8; Fri, 11 Dec 2026 12:19:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 50C976B05B9; Fri, 11 Dec 2026 12:19:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1D1406B05B7
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:19:37 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 96D381C4565
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:19:36 +0000 (UTC)
X-FDA: 85532363952.27.234DC3B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id CD489180018
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:19:34 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="An/vPzuX";
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797009574;
	b=OF48wxeyl4IzIRB8SodKFKflLVg1nTe/mwjOUL83YEtsMgZPyssdO+qrYb3KRF+upzvlB3
	iHnunl2hdBOXlERmpVL2qrn4zmTop2Mk1kwUxIeVRpFr56gAA+zDf1HthKRnDz06GsGJqw
	GqPQ90JjDuhFFrcnNmjh6GYJanPTQUQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797009574;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ScN9IqYDDTYJHzsgQ7WP2Hw3Fc0H7azX0lFXfujxisk=;
	b=yhA+ElzDnQjPKrrFWzk58IVd7eyoLITqEHGK/Nhg1zn5bZYMAxv6ADf8JVaiPMkCknYNe8
	IzAEVMm1sKT0+DUdRskYVHri/2Yx/QBASqLXN25oXCpBvLz1U9eAzbpfAkUrM8IuwajRYj
	udElN5INpquD8ZB++BKVVF/crMGlfKk=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="An/vPzuX";
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 60C9963751;
	Fri, 11 Dec 2026 17:19:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27E071F0156F;
	Fri, 11 Dec 2026 17:19:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009574;
	bh=ScN9IqYDDTYJHzsgQ7WP2Hw3Fc0H7azX0lFXfujxisk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=An/vPzuXIIQz0fPqR6PZm7r34fTMMQjDPORJy2cdDZu8PSGB8fk/pvXguLV319HdM
	 6NkWEOZp9bIuDH6XG0BlMogs1T5Juw7S9ushbIpMeZNp4n3TB+hG/tVldFWbdx5/YQ
	 SfDrZ4hwqLY+dTmhkSkxiHQ+oHEz77dfWqgrQX4ZT334+fyNF4uEtwDN+aRqyOBjqB
	 9etHOKU7y4MsJDAk+Y0xNKz5h6gRSVn6IopGB0pzH32NfCsV7mVIP7RNQkZJUxJ/qK
	 XTjev85z5+5+JXyRNoSG6ozzwtvlu5pTRU0quNIu6xaq5cZRekOlZRj8y84qIZmcz4
	 Nf+ks3gq3h6cA==
Message-ID: <14f85d20-f813-4351-b1eb-4645fc635dc3@kernel.org>
Date: Fri, 11 Dec 2026 18:19:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm: shmem: don't expose 'deny' and 'force' via the
 kernel command line
To: Baolin Wang <baolin.wang@linux.alibaba.com>, hughd@google.com,
 ziy@nvidia.com
Cc: liam@infradead.org, nico.pache@linux.dev, ryan.roberts@arm.com,
 dev.jain@arm.com, baohua@kernel.org, lance.yang@linux.dev,
 usama.arif@linux.dev, kas@kernel.org, ljs@kernel.org, linux-mm@kvack.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <786656ca9f7d56905c1fd5c959c511fe27394d8e.1796980847.git.baolin.wang@linux.alibaba.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <786656ca9f7d56905c1fd5c959c511fe27394d8e.1796980847.git.baolin.wang@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: CD489180018
X-Rspamd-Server: rspam03
X-Stat-Signature: h9c9kksqq91z8rffxg6mrb7idzgpm993
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797009574-54251
X-HE-Meta: U2FsdGVkX1/o/6xnoDijPdblzxnrDUqs7hpmNPlUHFQuZsJAYZLRXOrzNEywRAgzG1YDLTkpBLaOuczgPE8LyyTUfT5qeO8yax5W60BHGeEE80kma8vm9Sk29Rp3ZrXA0LV5hnUEfCqSupV6aiONAo4t/DgydVweXrXx+6CL0WjcGX8NGdaq0JI6ViE2uR/r9RBY2J9ZtGdxs5iZ42tgdndmX2MLcKO04hJt4NT88my/v/ZQOtsLiqv2CcLIhXis5Z1pyUPcPmLw9KWQrlZ1QwzTczzQC8vkuyWGlxnDosX81EGeBgRMM1bsCWLIdakX3PQGeE5jYx8yYbJFgUCN3KzvLECyJvq8tr6nksPwdMmfz2VG2YigoopSHrj/id8jFdQH8ZBzct97jJG/P2NLNpiT7ZkKk3Xmoa/a+Z2zzCSOhFJypF6U43+aw6IMbZvFY162J5OYZ9B1ddw/lw+Oe3THjrf3CyYUNFWk0f2VcZwn6SsPCSgIy5rWcdZ5eh/ZI48DUt9/c6c8rFZgoxkanN0WsuyKGauNnDhkzDB6jORNojjL9rP5dOmK29jH6LptY+CiftmiBsiDLdGVyjU/TOUgwebvCjk7cp7hYYVRtZH38VE1LbK/Sac6RAS0f+7nHnTpUqGQ/auouc0x2jON5x5pk0L0CBjbNKXGu8njTMN3se3fue/8WoGGUmKZfmlKSU3hHYb9kKso7rksxcZy4QUJTjK+Z30DdzM7FLciLOgiAgbfGAqQ/jPCkpiY+p7xaWby4WTC8VrXM3gRyxGomlF/X/29PhvRAANkagxWZMjvX1nM76+RFSOg1S4/Z6/mZA4m7e/l33KyQljQmgvVtkmZewYX9DsxL5BS5hjeA9UgaR/TG1T/Q+k9jg5UKbnWrYSOxYZVi0dIILqHk97/BQzARKkRWSlEyQCVpQzKnsJiVE6GeT2lPi5qRcIoNoGBRL0JRGl70fJtfO7wzon
 JgUsfR3Y
 2gCvwa9Ch1nJxYsknoJ2YgLBZwfn4KVnDMQV16i/UAa+6qcOsNauodImDcSXfWDbib+uPpaj5wm+lz2SsmbokvafzbllnxFkBUpd1z3EIhLn7/H2rygxRKBLSRNA6kzGmpqapUZbmmbqOC/rHOb5OQjSF3joCOgaI6FgbUWC28s1wbdEaPJZ7qi3hKtS7zKKjXSFugViyhE9QomuRxmaS0wiKNC4UmZOAEfhPwD8akR5h6KXEJeiuL8uMMCY+9ASC2mMGDhJLofo+DzV7nIloUD57PLsO0F6TddFXjbQDthyf1GKf5ovViAbVZtYQoydG1jotqfLO699MVYpGThxs7Xn6W6w4BwCnl0Jjy7yFl+X3ZB6r5FnCsqrzNHI3dRfIMgbD5CxTwWe9OZ7kJbUnHIE0U/rTzS5piWUBee90+/Ds9ZnbjfbtbmFyeApsXItgjM6NalO0dp1RCONly5xwtlhKxie1S09iqWqPkSa3C+4YzuuqfTpjvgnCyIck4L7S2h73egR5Frmsp4otzxr7o1p1ZQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 10:24, Baolin Wang wrote:
> Based on the previous discussion with Lorenzo[1], the 'deny' and 'force'
> options are testing-only configurations and shouldn't be exposed via the
> shmem kernel command line.
> 
> Additionally, these boot-time settings were already broken: 'deny' was
> reset to 'never' by shmem_init(), while 'force' normally failed validation
> because huge_shmem_orders_inherit had not yet been initialized.
> 
> So drop these debug options from the shmem kernel command line and update
> the documentation accordingly. They remain available through the
> top-level 'shmem_enabled' interface.
> 
> On parsing failure, fall back to 'never' rather than the configured
> default, so rejecting 'deny' does not unexpectedly enable huge pages.
> Update the documentation to reflect this fallback behavior.
> 
> [1] https://lore.kernel.org/all/6e4aae7b-2c71-4109-945c-6481efde3636@linux.alibaba.com/
> Suggested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Reviewed-by: Barry Song <baohua@kernel.org>
> Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
> ---

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

