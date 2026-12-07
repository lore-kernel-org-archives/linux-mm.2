Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 828E0606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 17:43:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nEDjlZsd
Received: by kanga.kvack.org (Postfix)
	id A51686B05B0; Mon,  7 Dec 2026 12:43:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A022E6B05B4; Mon,  7 Dec 2026 12:43:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8F5FF6B05B8; Mon,  7 Dec 2026 12:43:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 66F736B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:43:15 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D6DA280A67
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:43:14 +0000 (UTC)
X-FDA: 85517908308.23.15127B2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 21143180014
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:43:12 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nEDjlZsd;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796665393;
	b=Q4DMk2ZeOI6lzd6mBJAlPxrMYDKNsLscSvgt1qvhwzkebJxpqEn5lYy74wdV9UndDuC1PL
	MiucxOsd6bsqgImkwhOoJPPnQTiaCyVFkISUabrudGJwo1dcBHNe2pg0BjqvnYEJgBUIE/
	uj6D/181uHlHbl82JzmXFT9akUrCtjM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796665393;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MQMct79talKFMLT80j5/cLTeAM+kAlevUXtf6DulrEs=;
	b=aA1dLRIQ5OMTVgvwcS+b823w/SDipkfw/pLrmB2QqQlJoldoij8sW6lboFiKBYAQizY3tv
	HO6tW1sFOPMsrdCsvcBydFVKJT1bDl7jziaEIsk7ENww37JFxC0ue7+G1AGxzgrSq5ahkj
	+gn4GLpUbj3+vwukT+OnbyQc/r8McEY=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nEDjlZsd;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9EF7361210;
	Mon,  7 Dec 2026 17:43:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A4FF1F00936;
	Mon,  7 Dec 2026 17:43:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665392;
	bh=MQMct79talKFMLT80j5/cLTeAM+kAlevUXtf6DulrEs=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=nEDjlZsdSh1a0ScQVlvbyLxDfwQdJ06z2ai0yHY/8lqWL1+FKrpZJD9A9N6sY5MbE
	 bvjLHkI2z1d4PTNkb0bcxcizYAknCCtCdG2edzsIaUVvwV9LX0Fa5C/VNtyOIfyXCw
	 qXq3AJ5gY28YEzuyl8VZ5RQ9hlxmv0NjJ1neEUilxlJ7tms+rhOAqWR61GEJdBzyWJ
	 YCF81at/hZixe83EShUh21eaENcxa8/eGSfQjpcmTqSWA98jCQS96aoA1HDy0Pt7+V
	 x8SgCDwGRrTvjHewTTieT+yu+yPo25gDOrX7s5giaXAQ3eV7fd8XiL3N1PgX0Bz+A9
	 jbhPttGH91Tkw==
Message-ID: <7a4de3a3-dc0b-440e-aba3-a0a341de395a@kernel.org>
Date: Mon, 7 Dec 2026 18:43:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm, memcg: memcg is tracking changes through a dedictated
 git tree
From: "David Hildenbrand (Arm)" <david@kernel.org>
To: Michal Hocko <mhocko@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Shakeel Butt <shakeel.butt@linux.dev>,
 Roman Gushchin <guroan@gmail.com>
Cc: linux-mm@kvack.org, LKML <linux-kernel@vger.kernel.org>,
 Michal Hocko <mhocko@suse.com>
References: <axElxOlX-36DW-nn@tiehlicka>
 <20261207140755.25489-1-mhocko@kernel.org>
 <242cd5e2-259a-4b91-8493-a2160969f6f1@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <242cd5e2-259a-4b91-8493-a2160969f6f1@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 21143180014
X-Rspam-User:
X-Stat-Signature: agp1q9a68o9xr77mrr43kr97zcpuxqp4
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796665392-568950
X-HE-Meta: U2FsdGVkX1+55l9RlAdi/tgymv4TurjLfvD3jrCysY+JdPomMwivVW+cv16JE1rva/dn0rcbJz2R06QhQVx1sokz2QqaoVrKV+RV5FdWt2Buxc9AaaqvrLTiS6oZuk9SLUvj6e+WC1XBzYuSvdeD94/1j5OBisOcRknZTTh3gR+f7dG5z8VOGIdiiMQ8D43LDOoru7Wx/Jy5lcbwJ6Gjldpp/wiIBAgQQ6hULpWvwIlpWmeYswwEhIPBxpXL8iHTcOz0Z+M+PbDhanY93T+tCYqzgYJh7nMmwF0TMrV0AP/ja0ZeXEYH9VHjvG9N2yswOkUShN65OtpdZ+XPoxYVXnhBI9A6A2WeK2+NYNc8Gmmv7ioqLmSWesYWS9uT8WZ4jJ9Qov4Je2fiP16bEd9967Ker2H9earyJr+TpxTKQ9JdlsG1YPW1rCYYiPx2lvmUuuuX18/ZLyA3wKdrY3Ud0vGc2njf2qYiVMEyraz6fwpw/3kaScKlQeWuO9WG17M6M9Q7prhDvnyq4FCPF3gjo7h54cgtGRUlqWhF8imwJI1wMOVT0eGX59vwGCYrt3Grqu/usNJw5qlrBtGOfuVfFeIiUR9N2XT6ocokgkIhSbIaDzCC0jC4+bMswZFnXAzE/sbWQeGLnHDUPwsd2I33KYeR+FCmGHAwCmH+Jl3FKAkIkmcmJ+JBfCKD/BkhDYNfynzbBhcOipU9KYgA1EZSAT0ZCUk+AfYD2E6E8DDkqb1tGBoWcBsndYaIf5x2yM/Ztx+5mGTue4hcZwl6Nl4R878HyURUbpupTDguwqN8A7YNVwY85mig5PjttJbixYAA6WHv65Bd9IBhoCScbvzuti4M4FgDiOsiA+RypbPcJQSmDJ0vvtTuVpqY5sW/MRDW78tsjHzS70kZg53W8CsXTr9dQTC1lt7/pF/J5IQu2S7gffkyazx5yZx6xw1sG9LuOLfPT0JmFBJnT4IxCOF
 5S3C3T+e
 6nl1G4OG6b6cA32Zj+H6PFp44HaHb1ZS7i0CRuecIzAmDMhUXrScEL2soVggXpQ35EPriNmBSlhb8d617kEIUDQ556Q5P78mA4TcLTc2FlFnp/Dw+lDBqEX7jMTKpQf70wLWsRoe6Hz9eqtun6Jp2pthZom1wu1e2j0g6TST7/ICJH1F/4SdiMskx6dUzpSOalG7NXkOcclHNJu6KUmpwT8hFKYO0/kL7sB5pcoB5JG9DM5+je7ORnHt0Iw/kfQJ14hzrIcPCfCACyVirF5pYJtzJLoZVjMs0evHiqTQMyw10L5yLIHj5IB2lDqtVblFxuj1tqjYX/VB39ppE5efohm0M8x0xdvEc87QTcS+B9lVoAMJp0GTYIloNX2MjPlAYqOuvdB9wCeS+itUp7Ivf9Wj+xYsGwhbKLaNv1itd+vHRoYzUafqDlO+InjIBzv4cUyUbxIXHw154b0OAuEqP3pkSX5QpMcNcFm4U/r7mUBUz6QyeJ2cp4v/baE3IpZr7aCu2vCuBcRAzunZlWZfDa4ivyTiVlAd5a9JNpoj7QzB+cuD7uMByAWQmpuYd0DjKS6J+jlwdyW4kNv09QszUCBFbjk/1XVCPjj+2JcIe2Y2J6/j7YqNrUmlSvA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 15:31, David Hildenbrand (Arm) wrote:
> On 12/7/26 15:07, Michal Hocko wrote:
>> From: Michal Hocko <mhocko@suse.com>
>>
>> memcg related changes (those that are covered by "CONTROL GROUP - MEMORY
>> RESOURCE CONTROLLER (MEMCG)" MAINTAINERS entries) are maintained through
>> a dedicated git (git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git)
>> tree. PRs will then be routed through David's mm tree.
>>
>> This is effective since 7.4 release cycle concludes.
>>
>> Signed-off-by: Michal Hocko <mhocko@suse.com>
>> ---
>>  MAINTAINERS | 1 +
>>  1 file changed, 1 insertion(+)
>>
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index 9b112419e48b..87fd8c40cad4 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -6870,6 +6870,7 @@ R:	Muchun Song <muchun.song@linux.dev>
>>  R:	Harry Yoo <harry@kernel.org>
>>  L:	cgroups@vger.kernel.org
>>  L:	linux-mm@kvack.org
>> +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git
>>  S:	Maintained
>>  F:	Documentation/admin-guide/cgroup-v1/memory.rst
>>  F:	include/linux/memcontrol.h
> 
> 
> Acked-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> I shall pick this and send it to Linus later this week.
> 

There is a minor conflict with "MAINTAINERS: add Harry as reviewer for memcg"
staged by Andrew, so it's best if Andrew just queues this one as well.

-- 
Cheers,

David

