Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 64D5B606A323
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 15:21:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZyA5JrfN
Received: by kanga.kvack.org (Postfix)
	id 2903B6B05B0; Sat, 28 Nov 2026 10:21:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 241956B05B1; Sat, 28 Nov 2026 10:21:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 17E7D6B05B2; Sat, 28 Nov 2026 10:21:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E096A6B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 10:21:03 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 3D312A071A
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 15:21:03 +0000 (UTC)
X-FDA: 85484890806.24.7830F46
Received: from mta1.migadu.com (out-19.mta1.migadu.com [95.215.58.19])
	by imf05.hostedemail.com (Postfix) with ESMTP id 223D7100002
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 15:21:00 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ZyA5JrfN;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf05.hostedemail.com: domain of enze.li@linux.dev designates 95.215.58.19 as permitted sender) smtp.mailfrom=enze.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795879261;
	b=GNN0A6kYmk9Fyb0N+E41zGTkAso3clGso6m6OkWRE57bJ47zuMzOm5UksI6IRA5oeCiCMy
	Q+tZAxi+Z82BjtlmBpBgKmNbLWSk42GyKywucc3M7sclT9atelBqUthEW8pvdiiP80lqwa
	tFwhGOLy9IrMCu15bfy+upvBWkMshMI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795879261;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qm04MBvz2Y63JCUoqFg7aZSmg+lzVrWrvvpGSe6VlaM=;
	b=kDaAU9EJ0GoElBGguGiFEXfJkN6lO/pUbe8oxvvWmONz5Zs8LxShcfPseS3rF+QDf+ie5U
	jcrVpgpHfJavobuuhPoJx/ui3YBLnoioNgvAGXuo4OK+5EVDI9gBcwaP0C+jchqfeiIGQY
	D1hbpivSkbCdFWZ/NoP/ruWkA79OXX4=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ZyA5JrfN;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf05.hostedemail.com: domain of enze.li@linux.dev designates 95.215.58.19 as permitted sender) smtp.mailfrom=enze.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=m19Ljk9g6FgMkrcIQ7jKszAwt0BWjklpw89BgxqR/6w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795879259; v=1; x=1796484059;
 b=ZyA5JrfN6I3HfP4lZN9IMc9lmG5+jXFdsitOlQufLnTGEnIiRLDZCvdsXBPY+ugEZ+aA1RlW
 Ghx8xeOLlUsUPLa0O5N3kUvQqfVc4PvQNH1VkL8Z7VkGzPxw0eo5gOrWHOSeyjvs9TONzykv0v4
 i73ZC7ggywyJsBApfgAbye3c=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 87a3939ef98a29ef;
	Sat, 28 Nov 2026 15:20:59 +0000
X-Mizu-Trace-ID: 87a3939ef98a29ef
X-Migadu-Flow: FLOW_OUT
Message-ID: <821ded57-8755-43d0-b35d-88296a6a56d2@linux.dev>
Date: Sat, 28 Nov 2026 23:20:52 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 20/27] mm/damon/api: introduce user_report report type
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org,
 Aveline Noir <jm5905938@gmail.com>, Lian Wang <lianux.mm@gmail.com>
References: <20261124153636.91854-1-sj@kernel.org>
 <20261124153636.91854-21-sj@kernel.org>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261124153636.91854-21-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 223D7100002
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: p3aesazsct586hnbf96tufx1wsfa3zpo
X-HE-Tag: 1795879260-346707
X-HE-Meta: U2FsdGVkX1/jMicBg3rNINzyCGydiSuu7b3EQPXYgMxcFt7+9OvLBfla2NXGuCwxTsvQdRkyIYMpp8Ea53dfi71ohGWyOeR9Y/YS9xOizydoK1fL3pYETiOJRiVCuQEGlWkgM7pCLLC5K6g1+706w0S+bZze9OjIxUcqr4JRRpTqnWPPSrKMimIrpQuxrkHLA4rCttiI4a1HZ5oS6+RACb1fNL5dXe8ieibNOzHmR0Ipozvh6jqjGlPzZPpCDQm3c39PFzZh2UW+ZKheCLeDR+VaYIGkuHLC+xd9JcxX9Yntej7DMaeVITi0afTgMIONduENBFxinJbWUWedeo4ffl4ckj3DwlJmlE2nlQErrwRcWmNpx5enSY8agQTgjMHILGBXNzSNRjhev6jp9pH/ufTzqQoyk50Y3fVXrLQvuUtwJThB6mPBkSU3P3vCovkojJsDCS+NrU2t4tSa6k+vr/EAjhapJhEK4cWpgT6SvtHSSyqg2wS+75YoIIBn+tgbYR+/R24ucWUrvHI/QQJmRMpX8SKLS+Idem/Vuqejyf8p3c2YmvEdNQlsbm0sN+PJoJYbqENpNwHxQpIh1daBR+fww5cCqy266hT/vcLcRcqfPYYAFkwjEl6OIJCLRJhUSemZjEPI20yJN7t1lo3+lLWY0XJK09Pc3gFylCyMKOsEuDhXXamYWMmv30fzFmQJtBLZwoeE3rf3DIUC4o08Rr+wke4rzcQU15RVOSuxCLbQC3bINPkg4ZQ5miUDUmYebd9aGFZA40Pg1kCBaf7t1GGpmJwzYMotq8Tvf1yHnuMWsjoibhIbITKpYktwAD/lH5k620Wy/Jpsk8Pslj8MOKK9xo4GTXg3L2fVWxBJhGhHwN3Va7PMXLu1SVx70Qi5WEpUoO2hS2IFUYsM/8pLYBAQujWV/hZuKvzFg4IqeUgdsOC/VZnbjU7l8PEpEt7ej2V12Ja6vVLv3GVXoRC
 A/OQxaKZ
 qU8u1MjXst/O1w2C6A+OC+LOOTJy1T4k4u+X1nDCF9mP9/t49yh1eqWlWaeK8wNnm/WRZ+fF8XJuma6//vqEyDJCqjeMksjJKCdmjswXciUx8WNznP0JiTDeeU6+LDuYxRtVgT8TN5AAhO9cV6yDLWwHuxkNytghQpeR0V64KQ/Y7X0jVa9GONk2jBpyv/4zSBqRh8rkfUTSvKAbtPVy8J/dAguZmWxTpurQ4dZSMiKUxznxHIwKFKt1bO5d0+Pj4JEzRhZwomGhsQESbKVNnH0S9tADticCC+yKw0caUE6WMzcZZprPQTmSv4uJY8IH1iqoJH1XG7aQNa7bgBdOJWLTrVVzp462rJM4P5h3qkRotEyso65BAKTMcKO3O4br2ZllIwFPwpiyJqTjUkwNXv7oO4lwUEjSaZVABp83O4X85BK5vIz5GyNtbJM4uCZ6G0WC9o6vpvdmL8f7pu6T+v7MzbUxwbSMYurN2StTdD/awV/UqH38QpK5XZSpLThGarBly5KR/PbWZyIUCulY360sL6YkkunJswEfao/eum7iW6NvC49xa11v8/LU11HzwxQ0ltTubLujZWIix0a1nWll8LE3QS13Fn6+i7WeXwuxkvki5IjCkUdwLRg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ,

Small question on this one, mostly out of curiosity.

On 2026/11/24 23:36, SJ Park wrote:
> Users could know some data attribute information and willing to provide
> that to DAMON.  Introduce a new damon_report_type,
> DAMON_REPORT_TYPE_USER_REPORT, for such user-provided reports.
> 
> Reviewed-by: Aveline Noir <jm5905938@gmail.com>
> Reviewed-by: Lian Wang <lianux.mm@gmail.com>
> Signed-off-by: SJ Park <sj@kernel.org>
> ---
>  include/linux/damon.h | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/include/linux/damon.h b/include/linux/damon.h
> index 38efa41b3d1ab..45c82f536da59 100644
> --- a/include/linux/damon.h
> +++ b/include/linux/damon.h
> @@ -759,9 +759,11 @@ struct damon_intervals_goal {
>  
>  /**
>   * enum damon_report_type - Type of &struct damon_report.
> + *
> + * @DAMON_REPORT_TYPE_USER_REPORT:	User-generated report.
>   */
>  enum damon_report_type {
> -	NR_DAMON_REPORT_TYPES,
> +	DAMON_REPORT_TYPE_USER_REPORT,
>  };

Here NR_DAMON_REPORT_TYPES is replaced by the real member instead of
being kept at the end as a counter.  A couple of other DAMON enums do
keep one, e.g. NR_DAMON_OPS and NR_DAMON_SYSFS_CMDS.

Then again, quite a few DAMON enums like damos_action and damos_filter_type
don't have it either, so I guess there is no strict rule.  Was there a
specific reason for dropping it here?  My guess is that nothing needs to
iterate over the report types yet, so it would just sit there unused.

And if more report types show up later, would you rather add the NR_
member back at that point?

Just asking to understand the plan, no strong opinion on my side.

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze

