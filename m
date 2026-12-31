Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 30CAC606A683
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 13:17:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hitmux.com header.i=@hitmux.com header.a=rsa-sha256 header.s=default header.b=O4+l0yfk
Received: by kanga.kvack.org (Postfix)
	id B75B26B05B0; Thu, 31 Dec 2026 08:17:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B26326B05B1; Thu, 31 Dec 2026 08:17:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A15346B05B2; Thu, 31 Dec 2026 08:17:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 87D976B05B0
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 08:17:41 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 067F5120290
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 13:17:41 +0000 (UTC)
X-FDA: 85604330322.28.57083D6
Received: from out28-59.mail.aliyun.com (out28-59.mail.aliyun.com [115.124.28.59])
	by imf15.hostedemail.com (Postfix) with ESMTP id 2B43CA000A
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 13:17:37 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=hitmux.com header.s=default header.b=O4+l0yfk;
	spf=pass (imf15.hostedemail.com: domain of ck@hitmux.com designates 115.124.28.59 as permitted sender) smtp.mailfrom=ck@hitmux.com;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798723059;
	b=Pu/j3RHnPAWJ09bhPygH2yOx3WydEczD2zNh7RcPJ4A2KAlzoL69gGWCDjRkdJp+kiLitj
	irQcv3v6I+hU3EoH3f9WVdTq6FznNfcJ9p89dSjCpqZaRhpStbgmAjx+jCcNdo1a09gg13
	b4wcgS2idcXLkWniEi+ejgh29nHuqs8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798723059;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0kK5ejr3ytXE8esSUQdsbQxwLiiZk+3dnbQf6yLiF6o=;
	b=jGcmKsJedwgpFronLHB9/33azp7HO7HJCCe6Rnr9f03+1iviJ1T1hn+E1lpf2Fm7bZ3Ft5
	b259PDuCIhnJhYhyCEU5rIk+BR8EKo1tZmNN30wBiENHJXbXKv7jWbISU+66dQBeCmjOHC
	E37qjyx559DZbZsttKNPqNGhH1JlfnE=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=hitmux.com header.s=default header.b=O4+l0yfk;
	spf=pass (imf15.hostedemail.com: domain of ck@hitmux.com designates 115.124.28.59 as permitted sender) smtp.mailfrom=ck@hitmux.com;
	dmarc=none
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=hitmux.com; s=default;
	t=1798723053; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=0kK5ejr3ytXE8esSUQdsbQxwLiiZk+3dnbQf6yLiF6o=;
	b=O4+l0yfk2a1Y17GCDiApMYob3WFqI2NThRrOKG7AzUc2t+BCIDOCitdd0l8EByPHsISSL8P/NomlVo7+pB1nwjIJ0+mL0ef6WoKUvoa5BHULy6Y3EeNPI2ksci+s1poR7zEqHitnPDS/mwRC3mN70+xlY2TdZjDjl7MheLVDomaDXJtS4OdigA4mUPNu+Cve4eMYoOwL/RdzGye0eTW+NvSzNU+8PJY3A1EF8CYcCt5Xpkhoqc9P9ULs8b4h0qQVMpZGSXNEeEFXYfhXaCsNanIEAdTq/L8kuHu65u4d9/6MqKYNIh6gcbIhbqpGSC6i3S3m3WF6J6muQPgXXdD9bQ==
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.2264544|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_news_journal|0.0430894-0.00606229-0.950848;FP=10745543822473752643|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam011083006203;MF=ck@hitmux.com;NM=1;PH=DS;RN=14;RT=14;SR=0;TI=SMTPD_---.kaY.iXy_1798723047;
Received: from hitmux.org(mailfrom:ck@hitmux.com fp:SMTPD_---.kaY.iXy_1798723047 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 31 Dec 2026 21:17:31 +0800
From: Cao Kai <ck@hitmux.com>
To: Dev Jain <dev.jain@arm.com>
Cc: Cao Kai <ck@hitmux.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Harry Yoo <harry@kernel.org>,
	Hui Zhu <zhuhui@kylinos.cn>,
	Hui Zhu <hui.zhu@linux.dev>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] mm/compaction: skip no-op move_freelist_head() in fast_isolate_freepages()
Date: Thu, 31 Dec 2026 21:17:21 +0800
Message-ID: <20261231131723.567048-1-ck@hitmux.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <bfc75517-96a8-40ba-8e92-43086d9a6fde@arm.com>
References: <20261230123826.288731-1-ck@hitmux.com> <20261230123826.288731-2-ck@hitmux.com> <bfc75517-96a8-40ba-8e92-43086d9a6fde@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: zx3q4ir69u7mrwu9jyozj1abgoci5dty
X-Rspam-User:
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2B43CA000A
X-Rspamd-Server: rspam01
X-HE-Tag: 1798723057-545959
X-HE-Meta: U2FsdGVkX19r0YNTacMRiN37XrcyZvpYRbkqwqLVqAD5uiVBG2s61Qw15WfNBez64n9BURmvFBzGuNx5/jcPlAaHozLaNZNKcy5EL1uAH1HHlYfUkoACHUQBiBAyksDGUuXihU6SgJ6w6kERqe3lypjTILHc0xBlFqSzZJffX5b2GJ163eu1NJveGo8Oh1ErkveWagdquncNKb8g6eePlblQWmIahgetAhWxZaW5phUryd4V2ybF8+Qow+DTKs60dDz+rt442ojAeBzIe+I3XZuvdZcGGK1BAw1NseccdKteE982TBXhCAsI72wkwtBoc50LN2WksZge3j5fO9U0OFHcnU5r4rlRpOiPtZj+leYTns+vNqwn348S6Onhs1f4pXUvGGWj5DIhpcnAfnbN7+T2QSKN2n6g0/kBiiImbEixVXZm+FG/q62i7c8YoJqkAXuuK934YQJR5bXDWD/8jzAzJChnpyQuvG9XkERmPoUzoRyQLnoxANVBDeFc7l6/B/JqnlVVUFpwrkT8lyc0pJYHwNcaW0MpcZx7rXRNMCIvrid/rYuvU3S3kfN0czFJdewLElaPrrweWtUCMYCLzZlP19z3B/wTKh0SjpqxYVPAiLujrP4ah6ZBTBkvfpaz45a+n8p+hGd3Ehd+mgFetKUbZbJmabweR1dXuaD6giaS1Wk56mns5bLUQJov5rfUV3kZhCozRTHLpUapujg/RI3mftFvtXAE87GJxsClrhRAWGwD5C7GYP+CJ4Xs+Se50gLDN/Dzxh54nRgmHlDrLPBLfivajctbYDer7whQAvN2HHCnHMi4zK3HBhq7LfZsJcrcGMqVAENE2b1bbLx2sFeuC0ti1OO0knfEwIs/JgM/1RK5K5t/TYFCN+dbtVyKvF7qcsENalqICohhGPJV56qnQmN3U/8T7tKeAFnVOizV0pRRBowl4YFmaFhBvpJIH+P1uLVQv3K3Lh2uWnY
 hEwjCDUG
 kziNA1ICisigHGI5jEeogPZQdboOGP79q0LVEzS3uPOPwhjptiwqkWddB/0fUqnOiHOYIhiyHh1cCAIpS0NT80dwxWVBrD2Bo+A4lWIXAV4oB/3n1oLLLT79p06hWmHU9+ZhpHIvAKYWh7/8Ch+s6bRXSj5eEqe9VnQeqvfwJufKJDzREOVTH4txkqI4NMEQ6xevYDdBr8mjfxzjNkFUASHIV1tCAaJlyctdh5TS+8os7gxgme1n6QBK06L5OLrD4/e7SLNKsTI7Z6QkXwNlAJSvu999mgj2ytdVRlCg6Uf4ECz6UkAlKG4Xv+CizK2VPdFxk86ia7aErp8HyIzq67qv8KGNNmZI+Ah+YJy+haWsso4t8pJ1IJIB/5SQgLLPIkTf3JNNSWiK1mj2e8WMScRps6HsejcmdYrth1vy2aFmYrwCGJeu3yMinXVez0CGtC9PF
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dev,

Thanks for the review!

On 31/12/26, Dev Jain wrote:
> Makes sense to me. I think we should move the !list_entry_is_head()
> check into move_freelist_head() itself.

Good suggestion. I audited all callers: move_freelist_head() is static
and only called from fast_isolate_freepages(), while
move_freelist_tail() is only called from inside list_for_each_entry() in
fast_find_migrateblock() (so freepage can never be the list head there).

I will move !list_entry_is_head(freepage, freelist, buddy_list) into
move_freelist_head() in v2.

Best regards,
Cao Kai

