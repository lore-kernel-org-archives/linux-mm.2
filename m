Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 83C4E606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 17:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oDzw6mxj
Received: by kanga.kvack.org (Postfix)
	id A74306B05B3; Tue,  8 Dec 2026 12:08:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A4B606B05B4; Tue,  8 Dec 2026 12:08:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 960FC6B05BF; Tue,  8 Dec 2026 12:08:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7ADA76B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:08:33 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id EE89B1C218F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:08:32 +0000 (UTC)
X-FDA: 85521449664.18.32AA553
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 618FD180018
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:08:31 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oDzw6mxj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796749711;
	b=CJgg0RK189SA4jgKJG3hLFPd1f1fQXxF/BrXHmOicWCr4sKz9lecqkDVD52Ig+NIpQ4jGQ
	y5PA2PpmLx9KoxXxkk+chGIJAlersJbtB2q3kTawbMcyhPLBHn98ZJR0hu30P89Xswn3z/
	mYnGSpe7HCllr8oPbO0ktpr/VNDCGTc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796749711;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SWVy+Ra+nnIYo38Q5ea8HEbScVgxRCvTEyARwykqXWo=;
	b=anoxS9DXRtDTkYvBKWniG0JNMoCxjg7W4IdG13tXcBYmLaE3EdZ/3OQtxir/s9oL94EhQC
	L4pCSceNR/wMEagACtI4WwFZmeU8nN4yZ8LhhHFfLw924pQnM0VaeWFWWxStidPcp0Vomu
	8iDMXiBtRjDcUl9G3cBdjm/ygHcVcJk=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oDzw6mxj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CBD65626A6;
	Tue,  8 Dec 2026 17:08:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 577181F00936;
	Tue,  8 Dec 2026 17:08:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749710;
	bh=SWVy+Ra+nnIYo38Q5ea8HEbScVgxRCvTEyARwykqXWo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=oDzw6mxjivxzGfafvFK7k+U7mC5pc7D2+o+MtVPn17JR+hYUVb2yjTrVhJyKtwi/k
	 UBxxShbzso/hMEiK5Ls3qtTwYIS9QHEMEVxU2akyUl6Azth16nnerNT5WhPAARq19u
	 007LzRrhxu0pNmOMD2Tyya4KlBVV/Te48nH8SYsSlvZmjfLj8gCLW/x/6XyObDgCbq
	 GaOa1o8XS0fv0e0+b+r4DJq7x1zrkNtrQNqNurHvgmHJff476EI24xlUdTlr3uImMc
	 9YX1nyzmeopI74n5WxOCMEv53ZsB7YEGDNJFeUPa9odenfY9RM1XaYwlk/AeV+fu/o
	 H8JN7whxc+XXQ==
Date: Tue, 08 Dec 2026 07:08:29 -1000
Message-ID: <341bf0b2d39d48b4dfc11c72ba29867e@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 06/12] cgroup/freezer: test the freeze trap bit under siglock
In-Reply-To: <20261204184041.1489976-7-shakeel.butt@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev> <20261204184041.1489976-7-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 618FD180018
X-Stat-Signature: wr4gtx3e3uec1nbg6ps4ah7o8hsgskxt
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796749711-748586
X-HE-Meta: U2FsdGVkX1+8qv+QnyNgdt/JKKt3LO13WIiPZpXzt8M0dHMzN5Nxw7y5F0I3Ntq5S+w8AogSH0xIEE+NJJ1TL8Er/HoI1ZPDjcs66gJCoI6D2Yu5lkJlpM70+GUlmO0oJdHzDY4+Mu1AlqDHH3J/9V548nnKbwxTWp9MhQC145FR6++dc0F3hXL4jqc9znBkd1fM6/i5+aYDdsIptvjzdnmcKnZodlgPh+cSJotzLNuPktUuYyJh47hi511hbP4B0LQcnEoX0OoctBoJMpEby5tzWANxLfvjI72GnvWm/TLo7fVzKf6R82XdLukpY4wW3Ue5lJG+srBSiVOieE3MLWUGeiDcU0vUoD1wHfyTvLuymCACDI59dTlQPD92km1cCOOPYpifASh7R82mQ+EG76DODr7/Cqme/3w2ZTN/Y1565JfdHNShnP+9rMGqPUd2/RfU+CUifnqJDW1KxVNroF5QeJ2SIYTe9yVoX4TLpfFBKGG9EwLQvUGA1xXk6ILDtFKT+P/lTErcAwaAhoYch593vXCodHREQhJcqq4f3WQLCjrvEfSd0AP3gAv6cLXq2CARvfZIl1+YwX17Gk6ubs2R1i8giqCO9PvcbbOADZxvAO+uH4/4Vo1L/RZHv6GZb3BFV5crOEi+7F87okSOGEG0iXAn66F53ULqapLpRzGVpPAhVF8T0RxdLGBxMEgfFnisyhMbekP9J9mQBIfZDAUUEYiZikaib1mfjtOMtHL2dLNDJ3M8dH0Jvm+O2M9qEh6mSAM4RLdhQbJlqBWPa/QNmQRHr2O69GCcXHyyTS5vxPyAeJjy9iW8psuSc4p33PzcaHh7zLzNuW7WAiE7LCfH58lk45ky4FpBo97baBwsSNOCDTQONL6JRmqVsbH27PmLqDyWcMK5i/5KKSXzOTmGMbscFvdZHb93nd4oTjwyTdFTkWWYljp90cK/eu+6yWpLvtUijOzfcFGPdVf
 E1Y5756n
 Mn7BpnDGdKXHdYEEusp0q590koYFO8sZq9uQLy8UlYrHXEk+UQUgFTzf5STOqfwMguNM42Y30srsAbRCb5XUV4Ezot9zlBztus6BZBbobKxGiy228By2UYiUYu2Oyz5Ne1x0hEhE9qX2nYSiqBTbpaAH1csmwoy41EYe83OETRuUhrQ+QEIn5nGK3NBsJcXwLiF+zbm0R1A/yRj+vAFTSAFMCB73EDGOBHKwMN54oTxq9yHOZFk/XAMA6NZvnNnqLK56mLBPjsoLyYBm06K/huhAZIU+u6vyUzA255C6bKjY6oscyWMVbKd3iUJPqizcQOJwh0IAp8exAfeEwJl+flQCSY1mLBACNoQBv5k5E8HATJrwMxCvvKB1/m+p/l4ufSsesdDIgJ/IkP4G5MyPP1MM4rWK7AQHpyLj7jKUbRZyTyP951fn24hI90dMc7JYJA3SAf9na3rX3vdD+MwA18jfrGXdKVhDI8nLZCjaTXQpIOCfwzWqmQ6qFrMf8BFEKNKVXhrqCLo0Oirw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applied 6 to cgroup/for-7.4-fixes.

Thanks.

--
tejun

