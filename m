Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 41045606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 15:25:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YHJm/SRw
Received: by kanga.kvack.org (Postfix)
	id C7F9B6B05C0; Fri,  4 Dec 2026 10:25:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C566F6B05C1; Fri,  4 Dec 2026 10:25:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B940A6B05C2; Fri,  4 Dec 2026 10:25:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 882CC6B05C0
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:25:49 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 05A968048E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:25:49 +0000 (UTC)
X-FDA: 85506675618.29.E66AC54
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 60F85140007
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:25:47 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="YHJm/SRw";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796397947;
	b=57vFi/avjvpjnF5d71VXxozJoQTCvGORJpu6PY0F9/vjJKJ9bVFabIPqT+yZTMp5AGgfYA
	rJlLbH1045sekEnKso599zjpCbDH/tKM/1Ult1QfJV5CDx8UJFW5WaeYchqaJNAfmCtJNS
	KZ/gOuMIutVJoC6TQfxhH2shFkpJBw8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796397947;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=z50iT8OCMo378kb1fyrY0V/MGcl9ub+h0qrVrnZ7+4M=;
	b=PmFYsKKfTLDcwulYilla7/usYVkne6lk/zKzhv2219JXk7OHQ18RPRVmcJW4cPqWEGUNCP
	Q3wZ7sXCGmLqYodOASsgyiQLIp+EdGGQsypvAuvggBFopd8fj1/oMA2gN2ozp9UHdJ5hGk
	74oGtWJz0kpOtUJgoa07RsPC42yKRRQ=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="YHJm/SRw";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C3FE362093;
	Fri,  4 Dec 2026 15:25:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EA711F000C2;
	Fri,  4 Dec 2026 15:25:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796397946;
	bh=z50iT8OCMo378kb1fyrY0V/MGcl9ub+h0qrVrnZ7+4M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YHJm/SRw5MhDfRxE6TWRjhLZtvrZ0eD22XSdLnpapyVsO/HAqqaHbXhuZTgwWYimn
	 InpgfKWzWgUShzRxE5dV/L1X9HxFvEzhiJ3ThR+ud3OxEpFj2O4Rp6bQp0m1yWQZ9Q
	 saYce8UMjJRDxSwQD8hhicHVx4EqY2DT9sohyDYhnzvCpgCJ1uVQ9Mh0rAA1NCAJ1o
	 ZkFfn/+9RAWaS6iFNkfDvKPmU9lSBrY2zPLeuDnx6t4faD7o0aIdGumNo87KRcP/9X
	 EddyOYbjxNdcrBLl7V5fSbzaPIdefnKHOmXEdahpdcCJbt3pOHL3bKtvt+WPkjPVec
	 EzUQS0uZSK+GQ==
From: SJ Park <sj@kernel.org>
To: Aveline Noir <jm5905938@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	linux-kernel@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH] mm/damon/core: preserve deadlines when tuned intervals are unchanged
Date: Fri,  4 Dec 2026 07:25:38 -0800
Message-ID: <20261204152539.582522-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204-damon-preserve-tuning-deadlines-v1-1-fc3aca86a76f@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: yjps7m1y6n449nzt5rqihidjtzkazt64
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 60F85140007
X-Rspamd-Server: rspam07
X-HE-Tag: 1796397947-368675
X-HE-Meta: U2FsdGVkX18PlwTMJPbQowh42PDQeyT7pj4xy56KGM8iDHGYWl2DMpc77qS/hVOOfRVCauXO+9dC2rQykL5RXqkzi5Yp9foC8f9KYvBdAZ2D/bx+/lsj0qFVJyrswUZo50kh362ueiOz0K2A1l69QxIaajQbU09LRBIueXo90/AVobjQe1860NRYqJV/NRoHYg4eirNJQvsO19xhcncP4c50XyOy5lCqRxnTV5/h1m9CGejhWd7O7riB4doGaX6PB58jD0gT2YsX9kYO66M2eUpoepftxjybu2dHSzNtbBxvMcqz8HPTzfKw1Px8a4CcFr6GkEQcqcl8P1JBvQyGUhX04DPWt+I4zQ83wtIkkdSxWMOkvQDdeVMLsmAvI7KzL3Ht8w44sOQgrZd/gIBEYu0tuu++7wqBx7JfxRkSMLWyPYRqUAVLbRhY4ORV+nTMh4aFeIretYK6YuSZkW6mTw/ZcNsYIOEsG559EzIAx4FmFpB009F1OtPcg/JLjIC9RYVHAA5CvyS94bnoabhmM8rh4b485D4lnJ3I+xtmHe+HSzeOiZU2/ubB5ftRqxx+pmcoZFVDXEkdjqVP8FkQ707zoWcwdMOLuM+PW9Uipdm0MKCb7JkDI2VZRsAK3YXjIYKYUlWcLUV+DgR8G/r0QOvfOVMHzip/eiDHjmRUEB0NQO2bOc7dxXQJlJdrMMEVTaRF8CjnGTX01Pvay3baO8rJn6ZAEztp3iJBPvYWVgWIBomS9WjyEv0Nxo1Rjh8zm7TSjrS8QTHpWLd1ch0YqMlhsYYoMJCKHEBOIUZojkuEVufSBcIztK+xNNYWBdrLs7dyDd7gDLWSkbC6nR+8uBjuNvWs1wj5Cky1GJx7kMWiWu/zMpnh+EFVHLPNzhZ+fK1tMp6DYOrN3/16R8OpGUzKVr5YPBXOS5+KgrwTSISzwLDvsA1LQiF78pDuXXBQQlfcEHGZk3AD6r7v7QP
 1lE86sas
 q9mdvNzvUBtgBfd62ZMUKcRfb+vU2UhD14jlvpAoQH3iSR3sgsOGCpbZ5F/rV+gnV+fCTHaM+dRXnB1EJIkthwy+FJ7YMhZgg4DnvRN/QQ6jtgtFoI8WKUjpCfigVkABw+nYcdfCRpouFxMp3WwHw8KkPA5exoHLWFDC/H+2IZTqSWv600RKoKyzE0HVMu0dU/YpSnyoW8KfNsgMo3MyX22x1gKzlaWmGtoMBtiTQKR2NPGUCREMFtKmi/wGUk8S1X7r+K8/l2HnpwYqkKiEu3gKtKdpQKhthMlheWgMC8IYx5g+c+YUkjbd8cY3PRDN5x3QRP6QPBGFWcpLIFG7cbbVMYVihr34/1TTM34jnVl3/1sYiuPq2yNAcuBZ4/ORIuDYrAhM0zLrSuKttzsgYPWDT6MSsAO16667V0hhTce7q318VIVtqTFS3zP4AO1J9d9uvzV/6O2L8Hjx1EIP0VvRXXQnP+xo86pLB21hvFl6t3etLPnX8Y+ZpEg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 04:47:59 +1100 Aveline Noir <jm5905938@gmail.com> wrote:

> kdamond_tune_intervals() calls damon_set_attrs() even when clamping or
> rounding leaves the sampling and aggregation intervals unchanged. This
> restarts the ops update and DAMOS apply deadlines. Repeated same-value
> tuning can keep deferring longer update and apply intervals.
> 
> Return early when both intervals are unchanged.

Makes sense to me.

> 
> Fixes: f04b0fedbe71 ("mm/damon/core: implement intervals auto-tuning")
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>

Reviewed-by: SJ Park <sj@kernel.org>

This patch is applied to damon/next [1] tree.  I will repost it soon (~1 week)
as an mm.git merge request.  So, no action from your side is needed for now.

[1] https://origin.kernel.org/doc/html/latest/mm/damon/maintainer-profile.html#scm-trees


Thanks,
SJ

[...]

