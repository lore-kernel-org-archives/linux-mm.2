Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DD7F2606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 01:55:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QWbCBD8x
Received: by kanga.kvack.org (Postfix)
	id E85626B05B2; Thu,  3 Dec 2026 20:55:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E359F6B05B3; Thu,  3 Dec 2026 20:55:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D78436B05B4; Thu,  3 Dec 2026 20:55:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id B7D336B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:55:52 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D794FC0211
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:55:51 +0000 (UTC)
X-FDA: 85504634502.10.C1C0EB2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 42545180003
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:55:50 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QWbCBD8x;
	spf=pass (imf06.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796349350;
	b=hDht8lz/5x7/XlvI/+sngXdlw2i1klYY8tDm8hoGlghyRVNdKEPXxvuKnDTkj2/oviTnJN
	x+9hEMjJvBahTLj9fbYRL30+3XxmWSejCT6z8W0bY9NSTO88cVBu5QBHXHLnp9tVK/JBzA
	og/ed9BJzprSTcBlIpoKFNZSrvthsvg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796349350;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7NnU8Ub7wedrXBhwRN8FZ45mg6QjYdmxPy9fej2xO0k=;
	b=sfxH0bRUQZEsKkNKKChM+ScM+JiEy/wc07Fwg4qoeDjLZrzehiHuaKhfBSDZE0MeXrt6hy
	PXjtY7LLpxY9nJM4Xls4ImvsJrUTHQoDPE+4zE3hkMcuFEPzRtPSHYYxgOaGsNJlc0vHPg
	gsuscbdeBka4ApC8UF1bEZzhbRJ+R60=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QWbCBD8x;
	spf=pass (imf06.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 755204438E;
	Fri,  4 Dec 2026 01:55:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FA231F000C2;
	Fri,  4 Dec 2026 01:55:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796349349;
	bh=7NnU8Ub7wedrXBhwRN8FZ45mg6QjYdmxPy9fej2xO0k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QWbCBD8xoC/5A4KpBpJhplwWpF3jWgf4f4lSdf58YbrOoukoJG55lCb5Z6rrrByrP
	 uycfxD27PKja548KN/5xJ85xRQIW976iHrVimHa7VxMqdkIpGro3VaSPDg3FHJUJ1J
	 mkRmsQQyzmv+xr7YKsgPIw6bYVVmjHVtc/+SmGck+MPTseR8SMSd7tSiL0gnmUFMvj
	 glmTIt4FiTY+ojytIJPz+XOAvoO68O/gNw1nTWwVSwy/4M/a9BVr9BwZ4rOLSbA2ap
	 BSHVaHXHqgYXuw4qf7/eZv5GXBu8YcwiJp840tUqOhQGS1shgQbHhgQEtOR24c27fQ
	 Ddkrfe1yFS3Xw==
From: SJ Park <sj@kernel.org>
To: Aveline Noir <jm5905938@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	Kyuwon Cho <kyuwon.cho@skku.edu>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	Quanmin Yan <yanquanmin1@huawei.com>
Subject: Re: [PATCH] mm/damon/paddr: prevent address wrap in action walks
Date: Thu,  3 Dec 2026 17:55:41 -0800
Message-ID: <20261204015542.739911-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179631950347.120748.13154279814127682244.b4-reply@b4>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 42545180003
X-Rspam-User:
X-Stat-Signature: wnqzmhmc8w69duqmyws1drkbcjmi36qb
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796349350-838010
X-HE-Meta: U2FsdGVkX19DkgNHlqfrOdKa+4M1l80bQmDuq689z6lb4pVY7OlpjVNq6a2SGa2H1WTfrz53o34AX6rzeyOodKTHym6LKzAshlW9o+HsFza5khpvAavNFkR735YZJW9eB1/vtmIi8VHiktrD+20XG2Yehk7AC7VRup3XNRjnikomkMNTJhgbkGEy/LlOg6YCRuUGYFi0HFp2HzvvNLt7kvWNpe82Tv/Q7fwwAhtA8lYMWSckYSjnUVuack+1vurRK9b8K6Y/4MtS7AKNzQzxUjJgCb0vEWWnSv+Gs/tGPDJpzjSydPwazdpRk4gZl632AwN+mZgz3VvSZw6sn/zkqGeZETBagWyauLgcbK4kZW3Do9DOJpMATceSalPQXL7p0+lMiF6OiY1OcqCJvw8cYHY8NZhfadW47zH6CMmTvQlbJPpMqxwzpFhubtO/hjTY4IwDX6oT5Y2bybbhtaESVpqXQPqiahXEOzC/IRSY4TT2q71gBYuHKrWusYdpaGoUxGL7mrWQO088uIdkUIHHJId1tzrKfnZtAgzX2RyW94XVSWCuGd/yKGl8AdPWZgU8//ftHgfFsHFzsYEKLPQq0SMut8YKt3k5BM0Ttjqr1Q4/teDo0pt50RhVuncPdTDtuawpU9YvIxCW8r5FsyvPZKWyxPxBolBYtGN63voLPzvYdIMcURiYXrqJxTVgWzcKBtEdJajDIH7gFX2LG2zi7uXjAlhcNERg6/X1bcangGEnjlyXBE5OAw1kboceh+YfqRzKKJYClLI00qJEnA50Sa+D3k4ws//YNnUxAWoMVMc7gz1UY3Ll+gmzsDzIAdPXXfT8QZB1VbkN+Gk5WU0k63c7wHXeGvArZPv5g2BdZnFami35IuoYS0CVegN9fReFquX34T7RfhPqKO7x4lDzoHDSn8pjeHMvoCi4RqSs4ia2+uRtoBN5tzXTv1uIKNAjoWUQ7OfpONf3qxEQiZD
 LHmZ2K2O
 X1GNVLc0OfFGKTSvvyQXoawsSmYC0q14zt8cBmjJAHIPTr7nQHEgjlQSVVJGq1iL6YaY0EDWcbTsbN8y7TjJUNvwuqfZvdNXVnvB15xmz8pr1P95z+juTv/oO6yrxs9xCLM4F7jSnJuYiCg4GlwBLApsiX+9yY0IM6S20xOAndXp7p2cRtRoKOlqQdks/UhmxPMfJ0ywybQQ/BThUHm8lL/XmW0yllSFubRf97m65TZ0gLBCrzqB90UflfNNYuPuerXM50dt+hsrjyMKpUURGIQA6AV0zFnFWy4P6jEp/LUIy4Rea37ttYRbg5Tl1bhUNB7y2dm5ED4fxU3QVke202baexDuiCogbxFP9m8tXEzjM5pdwFYzlrsNly2V0Npk9hK7ilk2ajYx4YJWA7YkN/fPT2lCqtbP7HEaKyD8EU+bv7CiPT1VlgBIHGFR2jmsS3JElbuRGCFg65G4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 04:38:23 +1100 Aveline Noir <jm5905938@gmail.com> wrote:

> Hi Kyuwon,
> 
> On Fri, 04 Dec 2026 01:43:55 +0900 Kyuwon Cho wrote:
> 
> > A region whose converted end is near the maximum physical address can
> > make that addition wrap to zero.
> 
> This looks hard to trigger, but the consequences could be pretty serious.
> The code change itself looks good to me, and overall I think this fix is
> worth having. SJ, what do you think?

I agree the problem is better to be fixed, and deserve Cc: stable@.  The patch
may have rooms to improve in my opinion, though.  I added a few comments as a
reply.


Thanks,
SJ

[...]

