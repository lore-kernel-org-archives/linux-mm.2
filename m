Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6A7D1606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:10:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FyhbS638
Received: by kanga.kvack.org (Postfix)
	id 8B63B6B05B3; Fri, 11 Dec 2026 11:10:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 88E556B05B8; Fri, 11 Dec 2026 11:10:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7CBB96B05B9; Fri, 11 Dec 2026 11:10:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5D8766B05B3
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:10:55 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E969F1C4509
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:10:54 +0000 (UTC)
X-FDA: 85532190828.28.232F47C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 3C99240005
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:10:53 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FyhbS638;
	spf=pass (imf01.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797005453;
	b=f4L9QIa//j7XZ8jil0JKW3Rhb30MFihCrksfEVctbFBRvQHDm1ClYKt6MkNdmA4JgKrAmt
	5d4NUhMsCZuuAIrUWudpOXWARRLSsS9b7rjyYJa4L2OyBnIWfSWuJqSyEpuvakaXTHUG+T
	Pt5bM2uz6kXtkEoqBnH5kJeRGlwYqr0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797005453;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GIoU1fDZaYD3sxwFXEpmvOe74xJJDsmuH6epgq7g2rY=;
	b=IyxBWgPHY1kOGhExbcGKIGIrrOmHUwbeOdWqn2q37DGEwn2zWAx389dV1P92mEGCrCrPcQ
	FdRxIeAnbgILlse0VCp8CrIyLb2yvAUI+lJxsBUl+LRq59La9iUEWuo8N38W1qsUv7Z2nk
	/6rdp+8SA7uZlMF9B96Tm1tr93d4NG0=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FyhbS638;
	spf=pass (imf01.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6C00540D7D;
	Fri, 11 Dec 2026 16:10:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 207191F01563;
	Fri, 11 Dec 2026 16:10:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797005452;
	bh=GIoU1fDZaYD3sxwFXEpmvOe74xJJDsmuH6epgq7g2rY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FyhbS638FPut51mPjf2xOl7f7H22drpuPfYawhLH4ZsagxLjbkiQrLNLqQASUDixk
	 SFPD+qu/BkP/VE4WEghmaU5wwKW4YH/8vBXU/DJdx/Dfb/zQSbIfY2ZHIcAfWYbGCL
	 +bx0bNvYjemBDyAw42UGg5NzyRdU4WFVaEieK811ODBehs9IKY6wjFB3XVhYG+GRpp
	 omElQQxNeullMu8I+HvGuB8DYEGkrkpBQc92DhHGxLNSM8BovbM926W79yiqVf7uN1
	 ZE2PjxtLUywXIHKoMrlTvG8D0rhEbX59vVISfTUyxf5araLDbcC1XSjRbIeyiAIzps
	 MnOHJ2tF/+Zfw==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	jm5905938@gmail.com,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH v2] mm/damon/core: add kernel-doc for damon_set_target_pid()
Date: Fri, 11 Dec 2026 08:10:44 -0800
Message-ID: <20261211161045.95446-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211133750.62094-1-lienze@kylinos.cn>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 3C99240005
X-Stat-Signature: dyqyikyjseutohzsb9zy1bh91qfrhjpx
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797005453-757499
X-HE-Meta: U2FsdGVkX18TZGThTx7ELb9MrkQH801T2GBCJwi83ZpP5nO1CJhTbu+tCanlIH5+QMJNdsW/A3Ws1AZy9XtkGscMgb6hsCVSpIARdghTVHeS5VrhoJHrpKDfz3edQRQp/NU7HmABjrNmPp6W6VlMbSi3MSCB80hFxjeK+zjuWqLF0WPu/Nz+BY+VIDfzEuCiYn5QGv1JONP4hy+u4PKx8rnHawkPs+sd5DRTgZNLkwHxUOowKGge3RUOTyvXmumBIE99m+PazTwcxeaJI1AsxFpvnHOIfQNzL5EtTNg9L7iDg/PspBuxxAGW7vlRXclAbSpKmPKtHJ09O1Z4igfCRRB2w4ZUnSPUa8qqe2ZfZeZLLn/CDGNPuJizqP3NFcJrYArOxsaK2hGzpmvIOMoeRSR4HWksA/zOZp/eiBt3mq2wgLXOHrnEIv8HfiYrcSM2bbGmTo6giewAhhD/SifcLivJvVar0HI6MAPyye6M70M73wKgPuxEflVOXICdAsR0M3lRD5wH+l5DyDixhWlo62TXLyTMhyQO8WcIN+FAJ3bgo7Iv2O6Upr5Mj2jbhclNZrDEoiMQO+CfhhDM+WWEBE6wGUImbCGQnf10WzP41l/+P5z3lXWmn7v4V6cvhT2QyhnzA1lHv6G1oU3ZoUAquLeqJYqTnjrEqkN7mpxyIkwyI3A6HX4K52GLySDzaBsKQIQyNjP68oPDsuQfX6AjAsKg5fatvPtX+hJr/hKutbjeIBFOONktudw5JdAxwBR1bQYgJhQKQJll1i4B2E9agNMKvKCDkGlSjHrqILH1ApVcAOJLzmtGSYEdn7EajaB8LfESii47RFoCgTbIqCAfsKqEoKo0Og6WDaaEjaYBh7OMl48FnoiSW1M2SNemnKP178arGED7cuDCqQwJxBWZ0W/KQWF/45RDkf0Y3P2T9IBal5pxIjjpZH9YDfrYmbVcAxNGglcJ8Deu17VVj2N
 bbvLUdon
 ndpdVRIFNbIRY00MuysUR0ERvbJwpBI5/x7CQF8xPsa6B7cOsouG/z9nhDaTatmpneOTUvUdDZ5UC7UX74sISowTs+QIk91cWV9QMSHD7avAKK+fWPR2WFwfT3elrNqlbVfYD0K914MNadI1Z4lVCAFjjVcwi5L75l3F7DoNj46X1QmAV4Np7JMNmqQmWtexB/QZmUGYEZit9iLZNAX7vbNhMlCUSVeODrBbmynyKP34MrySlK5sDlF4wppcNpgCraqZRRW4Qz95RBMucOrpab2D2/baEKPVPb+Cxr2Hlbi93qYdy9JUehkT373YOCPYcf0d7eSLmkXnmq+n62VvpJVvc8Y0W+CNYUEqY1pO8hPA8z9+U7+lwi+c8teukuq193E6oSrNYocwjG87SoZ1HrEHrgI4xjNd1F2ksJuj9QU03H5VHJ7cHLuEyn8+QAprrV26/ghpwSZ91TcxytgmiR4wLaWiuSH+9ZI6hlOA5xp5rBCHu8EB7Z6twAefn5OC1gAT2uGrHYa55NcfU48PL3m9Xlg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 21:37:50 +0800 Enze Li <lienze@kylinos.cn> wrote:

> damon_set_target_pid() has only a one-line comment that does not
> describe its parameters, its return value, or the ownership of the
> struct pid reference it takes.
> 
> Convert the comment to kernel-doc and document those.
> 
> Signed-off-by: Enze Li <lienze@kylinos.cn>
> ---
> Changes in v2:
>  - Drop the code change; document the constraint instead.
>  - Link to v1: https://lore.kernel.org/all/20261206061915.294783-1-lienze@kylinos.cn/

I think you posted this too early.  Please give time to people for adding any
comments after you shared your next version posting plan, from the next time.

The patch looks ok to me.

Reviewed-by: SJ Park <sj@kernel.org>

I will add this patch to damon.git for-next tree [1] after 7.5-rc1 release.
So, no action from your side is needed for now.

[1] https://origin.kernel.org/doc/html/next/mm/damon/maintainer-profile.html#key-cycle-dates


Thanks,
SJ

[...]

