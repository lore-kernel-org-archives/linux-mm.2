Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5A6DA606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:52:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KkLUsmAV
Received: by kanga.kvack.org (Postfix)
	id 0E92D6B0656; Wed,  9 Dec 2026 21:52:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0C0AA6B0657; Wed,  9 Dec 2026 21:52:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F405F6B0658; Wed,  9 Dec 2026 21:52:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6DE4C6B0656
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:52:50 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id CD4231A05DD
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:52:49 +0000 (UTC)
X-FDA: 85526550858.12.52BFC9E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id 3A94218000D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:52:48 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KkLUsmAV;
	spf=pass (imf24.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796871168;
	b=hEzxUUheqXwsHMzqtAM2EPiEO0U7/3SCgE9vwGpt6x0Goh5usLgKcIjzRZCKPOVUIZZ4NH
	5uHmSQCwVRMjP5wu3Ej6N+W5fyexLyVJoLDHhHzEURnOyZMOMkvSAacqXqal/wIQA5ur3i
	QWIhJ3YQaMseLZJZu0JjTXszTrCcqF8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796871168;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jaNCMVRgHFo4ok78320M2azuSwHjUJZJEfKB2BY22FU=;
	b=wOk0Qztaxy6OlvVIwGPn34n9/ovJasyD36/N8oH5pe0XqMY3CzVuFfp3By8etURG9ZPW6E
	A51SKckUX8iIXCSNtAs5CcFQOZJqiMCevJkB2IhrlOXXRLeautgeUH5zFVpdjDL1xlqyRK
	a1bd3Go9iVX+HSOPeIykafQjBQTS4HQ=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KkLUsmAV;
	spf=pass (imf24.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 61C7140AC9;
	Thu, 10 Dec 2026 02:52:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 162EC1F0092B;
	Thu, 10 Dec 2026 02:52:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796871167;
	bh=jaNCMVRgHFo4ok78320M2azuSwHjUJZJEfKB2BY22FU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KkLUsmAVX9OmlaDFLEAFG7Lmgu+5PVrICg+PSa7xF1dfR3bHOgTHYzZNJax1dItSa
	 q2XFe+KqrvbUmWTWpIU2Y+msjnFme3yiwTcdNPyUmtQGKzlzB2mlAE1n3WGBhD+85P
	 f6X1zNuxe6iFTmdQrpGxEMDSdkikAcfiCz+9PnC2BZ6NwZXT8hKJveeyc21OCxySxy
	 bOJk11rNgQDOf7bL9C/Pz/c05Fb0+6G9fTEV2VwEkcTdZpYUEKMVv8OBrai0RPIBiy
	 z+c4TCnnhtBRJCfWOym0WAnjjSH0p8cfbXox3/wXo8z3abFGSjgSQfzRmA9haJXaur
	 7iTimQZ264vuQ==
From: SJ Park <sj@kernel.org>
To: SJ Park <sj@kernel.org>
Cc: liujinlong176@163.com,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	liujinlong <liujinlong@kylinos.cn>,
	Andrew Morton <akpm@linux-foundation.org>
Subject: Re: [PATCH] damon: fix typo and whitespace
Date: Wed,  9 Dec 2026 18:52:39 -0800
Message-ID: <20261210025240.94904-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209063647.92528-1-sj@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: fipaydibfgiyfh6quh3zzso73cknoh7w
X-Rspam-User:
X-Rspamd-Queue-Id: 3A94218000D
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796871168-596058
X-HE-Meta: U2FsdGVkX1+TNiafsEPSH7jpwIG6JJy1jnGdD/93azR9qBYNQt060lvIZRoFwQW51a14Ttwm6zfOFLo0ldzgqVWPRWLIL1ra+ZV+iVwE8n/ObkdrFUi5J0Cblc85/FvdoXPPE4GAdyYVP9CTdgLAFze0ZsiumIXVhvUrt+79nQyam7/D18YQPk/szxIRzq4/HzJu9mRdGND2v9fDAxDHlpaarjNvi22M1TxOSMLZVHBTZrCFc4To1hfAr8cYPTMfIEG2A/nXTXp1cNja0ESAuZwnXcSUD+/NvuXlCZYI3KiamN5yehyaP1/BtuvHbocefoeIhtFsok8so2OThoAn8uY6Ki2Mrz/brCcTnojRqvt2R+CPYixDdkikAKAvLqSGhzkfPS4bzI2XMTUyhUMspqUP/8HgN4UquAdcZ0ENwO4bJQGJe7595NA7IA0I9kM7oVyU+cGqHbecf6qQ3w5nd9MxE/RBmnM1MuHdakMMs19oZ3Y+x5b+Zfz+/mLqKyVKVpYI9YyzOIe7i5WlnHRaQDD3VtsrsYfWAn7ww6iApu3D4XJUnjdzeUjZJRGdA3NKVT62smOQElqbFEnZOE6o3BpseH5NV/Icg/YFGQCkcqb5v+aX9SV++BddQoJ3Ab8H74Eu5XY4JKl3PuNsFH5uITbKJ3sZLiOzERXY1jUE4Ag+oK1utG6cjX0EvJkLletc+Ehp4ZOWs/o8aHxQ5FpLgAKJWbA9QT8CahCyzDHL41ZZyZSUtp9FYkAD5Cl3xoH6gI4TmEEmexkh+hpX2GKhWy8F955ot43sWB2EjKh18fmONc2YNlI4tBRXytsVdINqJjenNLhn/5cC/RxC5FfqT7ixw9P8FbPaXyKxhmfbl1c0wp8mGpY7ov/mA10d+wdgjgAjWWFrQTIwzyU0QEFbZ/ZtxSHYDNyy4NxpbCaaanZ16ziUzMkuPHDjX/8hgz/tB5hUgZW1G/ZEU/3hBZr
 zHK8H4cQ
 U9FOjEgYzgPnAO0XpU3Ca6NYcFl5GUiZaiOMQqODWjxDF8TM/Fk+KNwG6hQyGJwplOIFzcwrZYzW32ihSyQ8gL6Bi6UW2E8XB2w6Vt6lTpupoLCQ9l9xkQbt8/ou78JBKMHqN4nImtAq0IJ84tmUqhxqzOeOde0kPxLQ8F5m04OQWUZhIwywSmt+5ElZdPhTmO0B71qqyDZXxWHZdWLklFUJOIqbHTL+dL75/fqqR/jKtSGOlozB4PdCfhoIEZgROSFAaeKI1gPMClDxo4PDwC+ncfljKlTw5b3fMXoqoJdL3MZCV8kBvQaNGrqbsTpO77ZdHEk2J91Th01lzQlHvHEJHKoj7R7qJsTi4aUHp9MQ9cfYyqvcFTnxDyT95Tv3h80CjYha60my9tqK+1i/ebgx7n86ytxm+PSKgOuVLAtBHzurplc6eHgJB9CbZ4XTrHtuRtpwGiLh8JCWCgaf6QkC/i0xISer1JHuayu2PDWVaffo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue,  8 Dec 2026 22:36:46 -0800 SJ Park <sj@kernel.org> wrote:
[...]
> I will add this patch to damon.git for-next tree [1] after 7.5-rc1 release.
> So, no action from your side is needed for now.
> 
> [1] https://origin.kernel.org/doc/html/next/mm/damon/maintainer-profile.html#key-cycle-dates

Maybe the subject prefix is better to be more consistent to other commits.
E.g., "mm/damon/{core,stat}:".  I will modify so when I add this to damon.git
for-next.


Thanks,
SJ

[...]

