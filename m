Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 80ED9606A681
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 04:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ey0M8N9m
Received: by kanga.kvack.org (Postfix)
	id 6DA646B05B1; Mon, 21 Dec 2026 23:22:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 68C9C6B05B3; Mon, 21 Dec 2026 23:22:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 57A476B05B4; Mon, 21 Dec 2026 23:22:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 2308B6B05B1
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 23:22:41 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 39300C159A
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:22:40 +0000 (UTC)
X-FDA: 85570322880.26.DCE58C8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 664F5140002
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:22:38 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ey0M8N9m;
	spf=pass (imf26.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797913358;
	b=KyPwdCHMS2kZ/s2YuPHgclo7oWRsRacZwqiuX/bpAw3jEJSigMybyz7cp4CxYH0GWTV9Bw
	h4nTua3CKgjNJSNvgRgh5BjVyJAbg8Xp5mvhsH2RDoqCIwlKr9Oy3P3DAQiRT9aAme1MAY
	scRYzO3CdkRX0rwNEeoQRwg7DAoSnA0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797913358;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YfK3UrA2aBkaN5Jw8SGzvwMnTABnbCx47QAPi4hTtnY=;
	b=IAyq0fwdxNjegyKYBza3wXHcJc2xH6580wVk9Fg08fJG9mV48MCUgb4ysKtPC1zPVP3jw1
	+PnX9AJUIrcWNxBin75usDYwtPxFy1naVMTtGyHoVZPG89w6kdm30ra0zgVV8KhmVYdJFd
	AjCh3D03RSDOxQ50q/WGHPm7wHAXpS4=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ey0M8N9m;
	spf=pass (imf26.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 68A12446A9;
	Tue, 22 Dec 2026 04:22:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 292731F000D9;
	Tue, 22 Dec 2026 04:22:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797913357;
	bh=YfK3UrA2aBkaN5Jw8SGzvwMnTABnbCx47QAPi4hTtnY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ey0M8N9mXHT9PeQf0L/9WlFXKCeRJcYSq2fiQ/5SjMosSerrN79MWY5Xlz820Kfhy
	 wqUMGjgYOw6c9DPTL4Y/em5XRS1RpB7skkkt2/6tKQu6Iq1QJPKH0bRYUseKcCaiG/
	 9AveZKfNsrW/a3kY7cbtv73qtMa7Hi+MBwQBOfQNlcudMMKzdXpQLw7fROH8+WekOt
	 V53BAfDWlPd6BAB9UqewOxzVtHX2ckgmGtmDW8zu5yJeQ+Mtqn874UnTivy4KPdTIb
	 0BShNcRWMlhOnYZzPpMr1Q7IXNAmfeXa7LWFdHLf7vB4yQySD3fY+YnjWPOuIb0xcg
	 CrhJ/2HOVlqlg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v6 01/27] vfio/pci: Factor out the reset logic in VFIO
 PCI device close path
From: Pasha Tatashin <tatashin@kernel.org>
To: Vipin Sharma <vipinsh@google.com>
Cc: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, kvm@vger.kernel.org, linux-mm@kvack.org, 
 linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
 ajayachandra@nvidia.com, alex@shazbot.org, amastro@fb.com, 
 ankita@nvidia.com, apopple@nvidia.com, bhelgaas@google.com, 
 chrisl@kernel.org, christian.koenig@amd.com, corbet@lwn.net, 
 dmatlack@google.com, graf@amazon.com, jacob.pan@linux.microsoft.com, 
 jgg@nvidia.com, jgg@ziepe.ca, jrhilke@google.com, julianr@linux.ibm.com, 
 kees@kernel.org, kevin.tian@intel.com, leon@kernel.org, leonro@nvidia.com, 
 lukas@wunner.de, mattev@meta.com, michal.winiarski@intel.com, 
 parav@nvidia.com, pasha.tatashin@soleen.com, praan@google.com, 
 pratyush@kernel.org, rananta@google.com, rdunlap@infradead.org, 
 rientjes@google.com, rodrigo.vivi@intel.com, rppt@kernel.org, 
 saeedm@nvidia.com, schnelle@linux.ibm.com, skhan@linuxfoundation.org, 
 skhawaja@google.com, vivek.kasireddy@intel.com, witu@nvidia.com, 
 yanjun.zhu@linux.dev, yi.l.liu@intel.com, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261102153656.1431701-2-vipinsh@google.com>
References: <20261102153656.1431701-1-vipinsh@google.com>
 <20261102153656.1431701-2-vipinsh@google.com>
Date: Mon, 21 Dec 2026 23:22:25 -0500
Message-Id: <179791334512.2593083.13231086951888859336.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=532; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=fAOwDWCW2BEiOb1H8IUt8DZD++XecT44E2mI+o7Tf1U=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKfsHkji5HCD045kQzYCn1ZOClGof7kBdAKsrh
 VzLmtwEeOCJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCayn7BwAKCRC7dyhM23N6
 3h7YD/9ObV3dZTvz3ukJiebA7Nd3Kyab95jLO+0EzfI5vIwcdmaR/evp+KtNHi/Ykyvs+YXm80I
 9VP+HJd1eX2aTfrTwVRkU+Le+fmGxDYYS1ruped4A6ylcHe4qgN7Uv/ic6eaLJbXFz6fcMZtXAP
 d2YjUN8KFZnBUSkU80kbxwldzniF5LzTR5VS093CneKkMe36pfP70GGPdL8WTXS38dBkSMBABSo
 S8HKbGDw/YZciBE2zzsE5ZcU1MZnzP5Ir/Vs3Kg3OFeH/S2Yqo7EMgq1coN7q7oi3hotRvmuPL5
 l1FBAWVJl0YrIxPI+JP5Da02bHQI/NqPLEQgNk8iKtHSV34IDMQFx3xpHZjunS84CgkkChELc3g
 9mYFw6A+HEx/pMU9q5yJnl8Y4duy1uSYow+Kdqdsb6LDjvDcUBMcShPy3uvH4jNtLRSHmAdPHzC
 3E8byyRCYUJ5cm0SkHMGyz2geozTPmrcXaWjD3reIIVWqjlw1Q3vG3KVXvatG8h7VtRWUzmpBzZ
 af8S8l4zYLxqI9QAnKil/DgEEr+8PymL94aZqHXzv1YGloXXuCnZ7Llw99TkFnFOr4NzWqKajEE
 s48lj4y1hgRP7jC/5mRXpDdQXWzFunpYPdDT05GS1gyp81i/8QDRRbLSOwfj+AmkCeVTtzsdsb/
 1wnUFjH6PI6voaQ==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Stat-Signature: y7ezezq7qn331tadhideorkq9zznrjxq
X-Rspam-User:
X-Rspamd-Queue-Id: 664F5140002
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797913358-588195
X-HE-Meta: U2FsdGVkX18o1dKoI1kAKfNgG0znfoDW7DhnFNhXWa7yGpONUttaeX0ZCY++VygXfZ6CHhFdWX6M16E+q+ZRHI8HMQ0ee77+WBLq4vwZWnTXutuwHRvPW8FZBLnJJ4qKebR0ahLkM7ha/UumBXT4m+Xw9SnNCaV90ccEHex8al6oz5MIhregCXyvdZCAraFuN0/gFddHx/rv9MPnPXRVl5utZceeUAHA9pvM9eAYgF/9/nUyda99RkENC6Kc5GGGbUMYPtWCjsK4FcOrKxULq/H73NzPtHApbpCl9OahqYhEZvsNB9jCVYFeuml3rOK+TDrNfv7tF4odI7fbUd21VtsaxxRYsmPul3BPG2rqERPrrQ9LKWHePu32woUs1k+x1yvv/SgsJUvR6N1nJvSjz4kYdlbj3kUwqZlEV3kMthIc9z00RQBd5pOz1mLhNIf+lcHfxIlD1w/f7T8lBdWLxl1hwYnPNDVfWeIZZdr+coZ2prEOEUDEKrhNUpHIl+xGwiBa50X/lZaJXRAugUNOdgf6P4sp4KrvJ7b5KnP53vVMQ7HiRlhNDFMGkA+RMV+mxEOdHlpc0hGsTpQgwDM0ftWt+JnZtpdbuBdzRnHhVzSqlpzbES4t5voeLecRlW20F/BkNASaSPswBfp5GFlS4+AAV4TUhz/ApIcGt4HLjmQ0wwaGqWxk5Ib9r/RjMY/qXJGkMVKdGla0rmJSQseq5uUV1efYgF25OIo0gL1dunJzO65sL1KlYgXjSftTRcZAYQKEo58VWxCSY6jgPi0uo7iJwKLd8lg5EjhdIjWO+cz7V2YwqTfe7pwee7AlkKLwTX3mtnbxN18d1S5quma7GJtVft1rc25BMvh5+PgwyIhnCGJUMoZZnBz0XCL2O5ePWEejokgs3IhczjcN6vuz6dyoc57NdS0ngBgTsLpzb+UllypzSXBpje2MnDY2BbS5e09fSn8QXcKSLeeIP7U
 zkAmLRW+
 vIYdmqBqArkh6x9CtEnKmKjtW8p8vt/AvRp/i9KUJTu1rHj59qVKOMeeJPoJbtTcLiQFh6CapCCwM7t+v0Xtxry6rVfQfJDb7VnrNTsqQbOTl26r8CGO0McFELdFakNs/ZaZmezbexjkCeWHuLxxqrma9wNNCsgPhr2qIaZNA/wwuqs9clXNxjeQyp8vdZn73WnBvZMJN5MqtsBPYDlBlBA/AQVN5W6imr6nuev4TC0iYWfxvh5/DI+0pMCRWXVZBOFr9dgRk/oisLlSUtoKIx7pj3zYA2SeGD4FLscie/gMN6qpDFNs6mULh+c4jZ6R0Yq5oa1KTZ0Q6gzIlqyJtcBea8j/yLg+hfVSytybgg9kmbO3ag6GPvYxTaeQ+qnFIQqwsEAU1tVuSM9VaktiP0/mu0TksUlntVcIpMCnWuq5+67xtzfAn5rqWvnO/Ixt4+ykzBqMC4LB8lAcKvA2mVPcPMGXGNsr0IWzS65vogNLyYj4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 02 Nov 2026 07:36:30 -0800, Vipin Sharma <vipinsh@google.com> wrote:
> vfio_pci_core_disable() is a very long function doing multiple things
> like exiting runtime power management, setting device to D0 power,
> clearing bus master, clearing irqs, freeing eventfds, releasing device
> regions, unmapping PCI bars, and performing device/bus resets.
> 
> The upcoming VFIO Liveupdate feature will also need to utilize same
> reset logic.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


