Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 519A4606A6B3
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 10:12:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=PtkgYvEd
Received: by kanga.kvack.org (Postfix)
	id 56B736B00EF; Mon, 28 Dec 2026 05:12:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 51C5D6B05B0; Mon, 28 Dec 2026 05:12:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3E4EB6B05B2; Mon, 28 Dec 2026 05:12:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1AEA66B00EF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 05:12:18 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 8159E160572
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 10:12:17 +0000 (UTC)
X-FDA: 85592976714.02.6399C12
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	by imf09.hostedemail.com (Postfix) with ESMTP id 448A1140011
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 10:12:15 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=PtkgYvEd;
	spf=pass (imf09.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.51 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798452735;
	b=tB23N71/oR6iB7s00GueGFYcmwOblJDh/vmUDK9ESYVlAwauvT5tNES6xho3m8dTwsBRlY
	v757SzU99uBNQmGqTcCO4NYBmq9lLSf+14/vx7GbpB/UelLrkXFpKhyjVmZDNofz1b/mkL
	ijNO5nHvg/VklaIxMjVMdCmYeBYsBOs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798452735;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pUpWGEXmgTtv8K9si7lu5SMRriGKKgucEgIf/gVRRU0=;
	b=c36ftf+KlfaCm2aSOHTAt6s4eCKrL7nK8q4iY8NRqBEIljzA8C/L3zaNQjcU+vSxFLkWe3
	YaRhouNtg2Eizkm+Y/NkEgtd3IZj0l6aAvHKqPNw7/2dk73MfGjwnM9pnKCIEuY38VjyC7
	sqeFZ9dhBlEE0JWw1/0qXAnsQulCBqk=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=PtkgYvEd;
	spf=pass (imf09.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.51 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so1095343f8f.0
        for <linux-mm@kvack.org>; Mon, 28 Dec 2026 02:12:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798452734; x=1799057534; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pUpWGEXmgTtv8K9si7lu5SMRriGKKgucEgIf/gVRRU0=;
        b=PtkgYvEdZUtUoZm+lJUQ5Dk/jfKkI3ca0mgdMu4j4x92sgYeR1+EWueoroD7RMkbKN
         pPJWBSyVgF23opmSvIEXht/5ySKWt4jlic8FCQlkdPYc4bpvD+1F6lZzoZhrOpGYtChH
         BmiywuOPvgfqGWBimGbpciDgsnuMRjAS7IEDLADvFHd1y5UVAbEUwQivjOGlNpCZryDH
         MnGC85Cal6QO9mW6uW29RzJqCmGkth0u1xwCQyKPKklW88jHVNRcdAG1todKnxPDND7h
         DFyNiRvfW/buva+W9+RPwPmwSulKUCzKsCCLpcWBJXhrqxsCVACULDlJaJqv7r97brBS
         GN3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798452734; x=1799057534;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pUpWGEXmgTtv8K9si7lu5SMRriGKKgucEgIf/gVRRU0=;
        b=maBtF1qJCtxhWyvsmHJsWrXvR8j9pdhtn6dEE6F9ay7ZsPIsRou848boeROZXZ3Hh3
         YN1sp+trUTJtAatcrdkC1aq8m3GLCXrL5rNkj8nsHCcmgwv5TE6ETLJvhvG6Pi7exk0C
         wpRfxKj3MFYuNFfEcR7JXX3x3UdbBkjAMOspEPkejhraZp5eTzzAAJhscAZuijhNYnC3
         ijI+NrVvVK82Vq6KASCOkvY2CWzkoBwzXxL3m6k37iWPjzTNU2dJbKVievmYmIYTycQv
         JOI/5hNIds3PgU/Cw9fUOwdfdyNHlfYeghSj+kQBLeqH8rvUH6jbpXdr0YcIRb2Sblyb
         9LZw==
X-Forwarded-Encrypted: i=1; AL+hErFhx5BPxOdhwqVJN3fFKU1Faq2eoDzadx4S20QvcOq5y9KC39glB1OYoux2xZ1drrT0ouX2uKlEvQ==@kvack.org
X-Gm-Message-State: AB4q+uHdoR8zB66KU3tewczs4424XwlvdsyiDvaiZl2fv9MmXPTDiyDs
	O0fMYBCgLs834VKZu2oaBb1YfKb1rnjORTUSxKfn9vfrahKlF8+9vzwqg6l32UGMU10=
X-Gm-Gg: AZFdTZdJEneYFlpT2ApZqtUGL5cDoliYL8AZ26kSFYHutpFV1jbIpknf5Yb2qPO7zgi
	t6MrsAReB//hqwd05uymVdzW5HWMTm/cnmXpC4jfYcpVStT7r+JAOG/9FmknfhCdSTORmIlelXl
	62/QgtXQRQNiMtYnDhF1ogXo21/D57RXscVEy/qBGjv4zjIRzKrjXvv9de1qxKP7cj3ZUZWKH10
	P/h1qgvz2WqWnrArjOemshRmVQf1JLoLv6mO48pclodlWWt1u13ecmFHpGA80842kS9Du6c8rdN
	w7MNlF3pLNAt/FEltYRX6TqgGI8hb3hDRjwctVF0YoetChxiH3pntfRgD94FziJp4NMsim9oEU1
	woYhdsCq6xHUhC7r7z16x7MFGimEycmpq6FuiJagreeYNrm+9xPegEO/snAqOZY2ZhPiOrbAKJN
	AARxOYkhcXXiVwPccWobPhuyV73UYmyEGA5j6j30YTjnZKUu9wyY2e0Q0Z8fgGC1lir7Abcxlay
	iQH9f7CLAE+Y3T6j7hCeZxUapqBujOcklJ3JHV7F2zVsSIhe0pdXHx6JjsjBz8+7RknIc/PRv4F
	vfWQW3V7zMxlSwOZsUzOvB/dLTkpbOjpg8Weh1A4pvUMAHKNS4EHjqcocA2GAz6l
X-Received: by 2002:a5d:59c2:0:b0:4ba:a47a:f21d with SMTP id ffacd0b85a97d-4effb797346mr30664156f8f.1.1798452733673;
        Mon, 28 Dec 2026 02:12:13 -0800 (PST)
Received: from localhost (109-81-17-209.rct.o2.cz. [109.81.17.209])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a5c3sm27537649f8f.3.2026.12.28.02.12.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:12:13 -0800 (PST)
Date: Mon, 28 Dec 2026 11:12:12 +0100
From: Michal Hocko <mhocko@suse.com>
To: Roman Gushchin <roman@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Shakeel Butt <shakeel.butt@linux.dev>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/oom_kill: avoid truncating oom_score_adj to zero in
 small memcgs
Message-ID: <azI1_Mk4j2RO39Ts@tiehlicka>
References: <20261227185917.2872668-1-roman@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261227185917.2872668-1-roman@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 448A1140011
X-Rspamd-Server: rspam03
X-Stat-Signature: dztgojz8t3faqgtn4pwmuhaqmkhfg4ou
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798452735-306766
X-HE-Meta: U2FsdGVkX18LFl54lLABhdAoLfTj0zSS1KQcDbT0tIP6j2Me9g2Q5PsbAStSTQev/v6vlXx1Wdhv3H2pAtDUDK6WU9FUXpkYfxs3sMLPPehVWvajWmaJQnn7XXiWobdUrUg0R+jByREGQHqt1jSc0s5iEuEhj+hcRxdGhCG8UGpjWf3rCpf7cZEnxdNr8IQL7kWyIiLPXhx+67XfC6RRpDwQq4q3OphtWCLU+BwP6rZG49N5Y5TeGbII0QbgLfCaiFCmvFoLaJyNu6MU9WwF+VDM/7QbgWRUiYWp5ziBjEdkSOiE2FOxRDwnTnPAHHzJMS2Gh1ButnLMBSQ3UX+DI1viS3Cxskbz8t2V1B5xE+Tes2fvcc2WWV52eWY3wzBcjg0wtp78nAEFbgRr0E/cIF2ErwQzBFcK/mt8WeRagw+e0rDXk6wW/A2/txHB2EQkXmMv2iTgpWPKr2830AyVVIfkmkCw1RYm3VIavE92bbpiWoUnLgmH/42VjMw6z04WJVutFHFwD/tHTIoLRBzD+jwGp6e2p/vC5JaKYMADkMJue9j5FWW6CXxK86QGipLYQPrjW6dRzur3UtrS0zz/7Y53tNKthuXqSuVLymHolHKQ5kHy7/xaiAY7o2L2/8+kOgM5fXFVJW+DLKIKjFY8lh3HaxtrTn2JCju4VKcQUIQF4vcA81+viuDbdfZh3BImUQOVoDjT6L/wZv9iHQF7agzqsMaJhYg+GM/Ji9tbKnl0PORMy8ErZYr+M0kxNCXK+ItmxXwJfQiy/E638VaUpnTQ2PJ19ghkT5DvmdlqMWBGzugjMUqN1Aj2XVBwpjZv/5hU3qmUWUIQn/OPb0l2164SUgtVN0ux6szehaUnhYnRYiQ5uVb1H+A9lqu468U/Ghgvv+rOU7IU/r0nuB4QRstEa5qsJlQhH+Gyr45z32itAzjxy1S5/mlRekg3oacoExxlqerNj5Ve226SqwO
 4Jdynvrm
 n68yUKJmoSLB2y6WE/S9EmtWE8pKDCZzvtcRuKlfaFuh2JfXjH7zq6BSlZH4ObmExeEstz9VDANuFEefhihH35pDvA5NNZexm/4Ctyo1z+1/Vi55pXpH5WxYVz3Gzl6uM5b04vfJwVnzl8tFtkRijG/8fwu8TBRUvEXJC2wR6BazsWtvZS9JqGHu1A97l/d4BFAtF93fwFlgGJOmiSqCERtWEaLSOwwF6kkXRaD2M549acknAY0PdMbBZjJ1dC1L3d4Beaz3zFGDBI6PFi05jdP8zXpk5ThijnPU4IpsHESi3dvCgKEV91P5rwvI2qDc2qjpfHNR6h4Zfg7ydBsvu2E9J5YxMcla/jOL95eNyFYVgCQw+m8GyzHpp1m3bermz+ZQ1Rj1HGg6iiZEBDBDsxxmYW7c484jqt3HQp7apZZUVtB7p2j8n5IsbHLU5CT8jczg4nl8d+lZOjwQOcra3aoDtoXSAFuy7oy5vP5RGd/RYZrC2/l8lIPJ+UTXzkYKJ8JmLm7Y2eZGytnVL1Ggz93nXEJkP7kJ4B2IAd9M7afDJ+0A2rlll0nYd4DyDSlWpafnuXjZDDuUyCjhSBlhexTYZJ94fZSOEzxEY7UVoy7hnYgACMvi3iGDwKITxcFR8/J/nh8IaQeVmLAw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun 27-12-26 10:59:17, Roman Gushchin wrote:
> Commit 61eafb00d55d ("mm, oom: fix and cleanup oom score calculations")
> changed oom_badness() to divide totalpages by OOM_SCORE_ADJ_MAX (1000)
> before multiplying by adj to avoid signed long overflow:
> 
>   adj *= totalpages / OOM_SCORE_ADJ_MAX;
> 
> When totalpages < 1000 (for example, in small memcgs with swap disabled),
> this division truncates to 0 and silently drops oom_score_adj completely.
> Even just above 1000 pages, dividing first loses a large fraction of the
> adjustment.
> 
> Use mult_frac((long)totalpages, adj, OOM_SCORE_ADJ_MAX) instead, which
> keeps full precision for small memcgs without risking signed overflow.
> 
> Fixes: 61eafb00d55d ("mm, oom: fix and cleanup oom score calculations")
> Signed-off-by: Roman Gushchin <roman@kernel.org>

Thanks. Applied to oom/for-7.6

> ---
>  mm/oom_kill.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/mm/oom_kill.c b/mm/oom_kill.c
> index 5d48bd862c27..aeae8f1ba1a0 100644
> --- a/mm/oom_kill.c
> +++ b/mm/oom_kill.c
> @@ -230,7 +230,7 @@ long oom_badness(struct task_struct *p, unsigned long totalpages)
>  	task_unlock(p);
>  
>  	/* Normalize to oom_score_adj units */
> -	adj *= totalpages / OOM_SCORE_ADJ_MAX;
> +	adj = mult_frac((long)totalpages, adj, OOM_SCORE_ADJ_MAX);
>  	points += adj;
>  
>  	return points;
> -- 
> 2.98.0

-- 
Michal Hocko
SUSE Labs

