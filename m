Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D8E96606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 00:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nJ+yM/k6
Received: by kanga.kvack.org (Postfix)
	id F10476B05B4; Wed,  2 Dec 2026 19:56:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EC1126B05B5; Wed,  2 Dec 2026 19:56:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DD6A96B05B6; Wed,  2 Dec 2026 19:56:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C33726B05B4
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:56:16 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 6845AA7834
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 00:56:16 +0000 (UTC)
X-FDA: 85500855552.11.7E30EB0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id D56CB40006
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 00:56:14 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="nJ+yM/k6";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796259374;
	b=8W3dN5Cra4C2I+BEAKQ7aznCLJLvzDDnlJOowxskoLeDMT7bjNViDS233rWdTuNCup2+Xx
	7tvhrJSgDQfuPcuDA+OD/2kBlU/sMSBSIAl3AO940Gcq+G2n9/bp93/W4moWKitpDGSDz7
	fZ4HaY9oTZPzatdebo6qUCd+omdDwnw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796259374;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/Hmbv5bjicKtHjSaccMVELC2wU09Oa9RTDdohJOpPkU=;
	b=xUqlrldxq7UsBTZXwL1G0WuLI+LXWxhnsV5gjIW0qZx/OYdFfmE99jt3C2tneKNtU0T/4K
	ttCIUv+0RmI/fdbdmv5LVpZw+qKV1C7gz2ariWZ6+0gRk4XAJ16rC2DHfTEB2rlFWEtvhu
	h8cBGVYFi8p6hc2QfGwHlmqP/ooJJBY=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="nJ+yM/k6";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6BB4D61126;
	Thu,  3 Dec 2026 00:56:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7C911F000C1;
	Thu,  3 Dec 2026 00:56:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796259374;
	bh=/Hmbv5bjicKtHjSaccMVELC2wU09Oa9RTDdohJOpPkU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nJ+yM/k6MjMaSlhG0wvoNE13so3FzBKOygxqIYr5HMZiBxvD86MsG4ZZE1LcwgBec
	 K53hLtY7RZET+bxomiDAwbAKLz7viVB+DYPniTMYI1O5lARLTrn496c35ywTA1+6EK
	 eDAkbShdrs9h5oN5pcVrSdWdr9JSkK2sLGyDOYBDupjsqhXY7GXEIMZ8TopGPQSulS
	 hiCy3BXhCmWswxEgOEwcjIoo3OXB/FKyYe59CWVvvEhGuz8toGT6xBwMrnjo9OC/8A
	 15VlUc5q7/upZjWu3RVit4SYYULLZYRnNkD93x7KE70zdHTqjugrPVzLFRZ1OG/IuE
	 LrHB6KNoHaoZA==
From: SJ Park <sj@kernel.org>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Brendan Higgins <brendan.higgins@linux.dev>,
	David Gow <davidgow@davidgow.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	damon@lists.linux.dev,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: Re: [PATCH 0/3] mm/damon: treat DAMOS core filters as a primary target selection method
Date: Wed,  2 Dec 2026 16:56:06 -0800
Message-ID: <20261203005606.1139214-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202151518.618069-1-sj@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: D56CB40006
X-Rspamd-Server: rspam12
X-Stat-Signature: bpqauj4jrg6ybay9nk7jtam8cwbbrcpc
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796259374-393110
X-HE-Meta: U2FsdGVkX18ui1BzB1gWpWw0I0vUhVBftkLh4XV6v2k7R9teMdzoH9ToCdEHRD+ATk5mfQXpKJc7u1gjyv9M7TNjVqgPZI5tdToUzkA13vdXGpCa7DAW9aRmkYOGVfVW61pTcQMnuEVCBVhCImMXjoapusEU4MSA1CcTdYI0iYZ1zy6dV1kW8ngx42i9YFnDaO7UB5ZgjFgacLRRW3dlWqjPYEr69qGqi7ofQU54LETP+y4RxohhGDNUptrC8ycwI9+FJKtkhove1msQS7hIaJidCdzwlws6gA+648pluZudjBtWra8P8VyFJFCEsn7QmCQcqwhLBz6Kgn35RTfCkymiacWvj5o2S3bz6fZlDNLKPGg1csvci3TmfKzbmqyKxn87DinFyDqGFwFCEy+gGviXVA5EDTteBnTfEyKP6khUOFsahItUd/mWpBfMZj6Amt7e+dfDwB++VKhADAKh0L66D8PMBZfLk7GvSrlQic2yN3+R1+LNiHIJvILznrJpPPVjAjNcz/hhyR6uKD1IDbCzLUhUaGCTmf8oqFw5GH/8oHGu/0T8iCBONuczj5tBeTexr/3Hnr1piEsmmGlV3Sd/fZnhHPg2TOHCT1xJeT8b9Gx+6DwyhduH4/JtKDYQ3bgzuZ+MXJ2nyYwWsITX7QGGapC4yWP6sij5MJvyLJSczsT7kbbLij7cS/0Lt6cWeB/EJtUHkDK44z2K4qCavx3ctycvDxtEByuJtjEj3g2BuGRbgDi9KK4/9EuPqw3JNUQzLvLAprIpawFy79KcBMT/43T4ZLJQ13Y8H4teeM1DNNNU/3GEBJTbOIMal5R9ls28+DEMNgP153dW6nY71iGxAli/VKm1aPVgxKet0m+kivai0hJPkJL/fLH1pR9OvCtSGK+Mve9rcefrWFfF27ANXovumjEKmBZqjaUYXDmYkx8f6W1mc4azTxnWzzV89VmHYBir6+qEzWyHKP6
 C7mQBA9b
 6+mUozs7iM1BsffbAYfSZh3JvTPN9cvSm15wl5cKp34Xdf8V1LWJYixAju5aw7ogzZA05qqpaN273BTsS8TOrih1ycAJS/CsLD0IXq4ZJgSgb4h8SDcD3XRx+W5YNXavfm2zTyOxsyTCS1yFY936imbZsQimpX/YboJT8TnZjJri/+wXSpo9YqjwZNVr5OO64my153nScLg+JDAvrnx3vzzYPJDrHLP2g/uSFRItVYO6K8vBxHBWzwXd4tUBJq2JjvDaFnkDcNMXlQm+cn/lHsl2w15dgy4oPpyN7Q5kr6XwIzO5K4oJUBTAK0uOdvsrfv7jhJwX6QyX7ZQOhkOs8wn6mu/XhyHyB/77hcG5Jhe70fikokWbLW5L+3q4guFc1sgRAJ1JEyoZozNCz31lXB7HXUPKF9GbOETbmi82OOU/6BW2T+QRe5TB00iJ+sI8ugyHPvgfC926h3kw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed,  2 Dec 2026 07:15:14 -0800 SJ Park <sj@kernel.org> wrote:

[...]
> One consequence of this change is the behavioral change of
> eligible_mem_bp DAMOS quota goal type.  It was ignoring core filters.
> This change makes it aware of core filters.  It is difficult to imagine
> real users that depend on the old behavior.  And the new behavior is
> more intuitive in my opinion.

Ravi found there are users who depend on the old behavior.  I will [1] post a
new version that keeps the old behavior for the quota goal type.

Andrew, could you please drop this series from mm.git?

[1] https://lore.kernel.org/20261203005328.1139049-1-sj@kernel.org


Thanks,
SJ

[...]

