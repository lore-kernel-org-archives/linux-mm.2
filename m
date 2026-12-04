Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6982B606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 15:18:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wa6uWG5Q
Received: by kanga.kvack.org (Postfix)
	id 850566B05B1; Fri,  4 Dec 2026 10:18:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 827656B05BD; Fri,  4 Dec 2026 10:18:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 763C26B05BE; Fri,  4 Dec 2026 10:18:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5A7956B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:18:06 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 4FD1A80466
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:18:05 +0000 (UTC)
X-FDA: 85506656130.05.4CC0BFD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id AA34420009
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:18:03 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Wa6uWG5Q;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796397483;
	b=YSZjw7++2F071oaNME2zartYy+FBtcu1fq/s5h71tnHTtX2GBJgMBs718OG8C9p3masBSi
	WzQjQvhIXfsuqwNRf6eccxCK+RCMOOXE6HoauoFfbCFqzEi6EjWss2i9lb1FICGEf9fhuT
	66iKXtBn8ZWrWQ+1diMK8jNibY0PtA4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796397483;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HlhXqHVGzNe5LDUhHCWCQKHswjvCWPjcXTbIIkEg9DY=;
	b=25+faM9I2fH8ew7gmgr74LxAqkQpeSFLvD5CRrWhT4HUjH5N8kzomIKjB1ymIHydj2hK4C
	l14ilFwRXu53iwPq8XPQ1GZF2qIgCsDBgMiZXLf4Jdf6XAThR6pIG+18T4MlS0nRb27BtC
	r2fN+2SSPBK3tmmG32KDilsCjkiuXvw=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Wa6uWG5Q;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 06EFB40E49;
	Fri,  4 Dec 2026 15:18:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93DE51F00897;
	Fri,  4 Dec 2026 15:18:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796397482;
	bh=HlhXqHVGzNe5LDUhHCWCQKHswjvCWPjcXTbIIkEg9DY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wa6uWG5QPQTJfQdqRq3g0qe/Edwd3pCoyZ0tFdWvsSc5sHADEYXMspe4YMMjW7zhN
	 K1NCj/c64RBilE7XoYyPPymj4l+odzItJlOUUq5p9N8zqpst4nKMPvZ9wwUsKuUWno
	 KhKMmMpArVWMqoxVsZ5SLFO1Gn69sbTd/sHdy3lzHm/+tVmyc7pIdAmb4rxJRVxsEJ
	 59KH6zw3u61d/HNeU/f4IM7mMgAEoKaJGb2CW7uFae/Nx6PBx+w7437inW2Sf6ahcu
	 q1GjNqrNTMu8YoPLgpH6Yfx75f+rpCFGeMJN+s2+wfRTHLJIoPQe5UKjvwZViPFfQU
	 Q+Co8DtejQfSw==
From: SJ Park <sj@kernel.org>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Quanmin Yan <yanquanmin1@huawei.com>,
	Aveline Noir <jm5905938@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH v2 0/4] mm/damon/paddr: prevent address wrap in action walks
Date: Fri,  4 Dec 2026 07:17:54 -0800
Message-ID: <20261204151755.582087-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179636379461.1106205.17118044826561378975@skku.edu>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: z6w6tjt3xsjsa461koeqwf594o6tfooi
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: AA34420009
X-Rspamd-Server: rspam07
X-HE-Tag: 1796397483-171268
X-HE-Meta: U2FsdGVkX18vDMnl1eQsWA21v29Tke9T4hHeccolORXu3bSjxgQb+F17rCNHQqc7i58Syr9WmbWSJvRdybf2XVS1f238UzFTtygDaWQ/TdbpnQaWULJonw4kyg0HfK2I7oBotEZwkBzvQG8RscC0uh67tcVjr4/NNCpKejJXR9XOOj/bp6oTeASlG3QhG5HGyVMS4zfVwTeLKpQ/YxG3/Qk3p824AvVR2872pWS8Sg67XSaRSjaMN0itDaNRTIprdKROxNyi7nBRatRpmxiq42Ig3CAErzSW7ApRnAM5HpxNeoJ5nCYrC0lu9GpIROp1Yqoc6VVmNu3MJOWRXPQgpGMPHKS0maPn4TcqGqFooTGt/KU6xrEFJjl4+xNppU3yAo5WfdSEhVp9723n49pxEmoNv0nkdVDA2VgiCVp7jextpbgFLDZLQx6oCue0oGkWXpLV0O/gAV8gIy/JnKtYoxGlcnRqvgL0W+eFBxO2ZwRDSpCU7FI1otYdSEwnfeUFOuoF7XvnVAydc6cLQjyGWUmrOOak5l4pWKXHLIuP/q3w8ohetXq0V+um0UwMkhm4jOHUXYeh3ZZZS5nPXj2ynN27Hwwg/3ZujmFcJAeK6dZ59Mt17B7oWl6Tv8waYejg0HSBU17l/83f7LpG9oFQVgTGoa5J1J+0ILveQREK0piOWdl3BBJudNgRmpSJgRdGF9K0Eym495i2cdYyAvpIKhDw7HDfWw6IPaMd2LhKzJT9LJ7NLBapyB7gE/EEr9M/2ESZrveRofj5+702uxF6+8KQ3LHFvmiY3ZUa1AFCFuuhTjcS+Tl6b1hMcN9lwcjUkkq8Gy8Zl7cvyqVRCaGWJYwfuahCdLZqTopgHXaioefar1MjPbdzVbyveerAWlYmreENee71zxepg0qWn+m5DVYChQMGyKRblQ4iOkTnvGvwXUFd8w0+xuJ9N6eChfz9v49/tYjhr/VP33BbkQV
 nbmXUrZf
 F1rit/6iNFtJKMMNb5ZocXdtCLeFszuqSmR0e28pfr9PIccVAtnojiPmQ+PFsdtl9pTfESp6OU4x2Axpl00yGCCnwPPfUuJaFNoUllAP2XEwI1ueuSadKjV66/S0Li5QX37j3wWLfN06cjCELz1tCP0C1RBgR1BzMRsXNCx2oezLj06bx8qNcM662o6TrKx8tOMYI3sj+C1jMqU7H0k0lA1yap0aWKrnI02azMWPJJL2DK0SfWwObRuuUmr1XgWES0mwUkrDSNoBhjnD1Io+NJFjnBFb6ALp7NWj6nFHNOYaHwrwSt0qb2pwPZNWWhQMCyYbJVmrKunNVXsttAmxnUVknwOnx4LcXnDXm51/KM/A02Q2eb+DAVOliQa1iOlWj2FPLEcafx91teZhHhz7Dk9MGkQPI6I1otATtszbaENWBb678cAFSuNz7LA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Kyuwon,


Thank you for revisioning.  But, from the next time, please don't post a new
version of a patch without ensuring the discussions on the previous version is
completed.  Please reply to all comments unless it is clearly there is nothing
to reply, and share your next version posting plan.  Then wait a sufficient
time to ensure no person object to the plan.

On Fri,  4 Dec 2026 15:36:55 +0900 Kyuwon Cho <kyuwon.cho@skku.edu> wrote:

> The four physical-address DAMOS action walks can wrap their cursor near
> PHYS_ADDR_MAX and then scan almost the entire physical address space.

Please mention this is not just one more time iteration, but could be
indefinite times repeat.

> Split the fixes by introducing commit so each can be backported
> independently. Each patch open-codes the saturating advance requested by
> SJ Park and carries its own Fixes and stable tags.
> 
> The conversion-hoisting optimization from v1 is posted separately and is
> not marked for stable.

I now think the optimization is better to be made together with this series.  I
left details about that and more comments to patch 1.  Most of the comments
also be applied to other patches of this series.  Please read and reply.


Thanks,
SJ

[...]

