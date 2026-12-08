Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B26CD606A336
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 09:13:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LEvXy0ku
Received: by kanga.kvack.org (Postfix)
	id D04766B05B0; Tue,  8 Dec 2026 04:13:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CDD8A6B05B2; Tue,  8 Dec 2026 04:13:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BF2836B05B3; Tue,  8 Dec 2026 04:13:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9B6086B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:13:08 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 66CED140A9A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:13:07 +0000 (UTC)
X-FDA: 85520251614.05.08FFC78
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	by imf25.hostedemail.com (Postfix) with ESMTP id 7D501A0010
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:13:05 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=LEvXy0ku;
	spf=pass (imf25.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.46 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796721185;
	b=zcltcYMcrtlRXiYpgsP214bgp++A9c4lGuu+3iYf4jD9xitmFUcIdHTEodWuoRuqfdidd9
	mN/wMT/7XDU8VP0tJQXgqPqSOozZtgGw/z7STwFkJ65brMtPIA+5pRPmcpqDjMHsY+zpvs
	OayIo+Wl0RIXoJAU45lnVSXgjlv05a8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796721185;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7k3uhEVS8Ac2X1ZB8vh8ok7OvTskOI7CwqejVEjQXCs=;
	b=OX/SnARqz2UE0kGnAmvzWdCeY5HoCDTiZbVZ4vlpIyCkctrn8aXzZ92Ggqc9bfeEc1ifG6
	V/knqUZJa+kBVz+RqHbwU/hLKr8BtrBHS0Gt6AIzejqkCFwb5p260F/BZfa6tmtMaLP4VZ
	XoYyWsmOMwhOPRgJr5DoxWwfKTVjEDA=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=LEvXy0ku;
	spf=pass (imf25.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.46 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc0b273d2dso1463725e9.3
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 01:13:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796721184; x=1797325984; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7k3uhEVS8Ac2X1ZB8vh8ok7OvTskOI7CwqejVEjQXCs=;
        b=LEvXy0kuQprs0lJfmPCZ+nVS9bBtdAOkgEV1V1bunlpTU0DudOl21q9AU3XWj8KQTt
         EU9qNSamwXL3yJxNvFWzUyZSdfevzrEMtwiA8L2dFWG7ZgVw2zxKjX7uxi4HRiSEWqyI
         6+VpFqU6qmwrOnCfRq2KL0a24Rnd5vxKpIbFJ5F/O44lGxCowt6Vo8uoMEtg/E6JLL8/
         XTuk/vTg1xcIhvqGfpKv5738e+ME5pCtSmA5OAzH6jUSY/f3/FNucS6rHEptT0xBzTt0
         XeJRI+pIFY+MD5YKxCc+44C52V73gP4cwbhOfLG82CPzKuJO4LT+oqUc2xP4ixBI/k/M
         XolA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721184; x=1797325984;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7k3uhEVS8Ac2X1ZB8vh8ok7OvTskOI7CwqejVEjQXCs=;
        b=NqxPsHwTW+t+RNDYy2ENf049oKc8e+EFlVRDsx3rmwQI8sqIdy6OmuSCoDih0bxe+b
         LvB7M9TbAmH0fy86Ko19375rO0e2S4K32SItCGnmsA67P93VZtP37iAGts9EbCnzJyJD
         9tQcfvyvWYLJvcz9C99BPTZv4fBbT8OWh6sAuYiKnKXA/gsmjvIM9HyWQ4zdlHXcmIm/
         BMKVQvTty7pPha5Epumh0t9ndjXd2OVCdsQSm2jpC41CcRwvW46dEAVGutbynQQM+aKp
         s2IBfNmHNnyaNkeM/YfXtE2B4ydSQol3nN5zHEOxWEulhY7GU0/rhaRJfT9jZrz6A/wg
         NAfg==
X-Gm-Message-State: APuU4Z/ppTQY2fZd2Gxe5hQYgaI6E0yhryVkChXF6QgZJN80fgMAH3hr
	H00yawRlnpSDw5Lp+xTzrRb+Yjhr9iH+ikn8BAGL7mbvv/yesGwLbv5G
X-Gm-Gg: AZFdTZcPZ3b6F6B8YRKoXf7OoymLdHd2pcwzoIogipfoZk6Xu9o1u6PfUBXlkD29D2q
	3bEQJuTZ34lpfPHj/ZQQ0QqHolhwemAjBkznE3OFF49lMq8kWzo+MVui/kfTmuNyT/h31+HmeZI
	CvSW7hy8UF52t5d0vb6riveZKJ7mHiDokq49Mcj0NA+VIXlU/lFRM5DVE5r64F55GQIUXfsVbME
	HTLAAZ292etReSfgYFJ43b9B25oK6G4xelIXjkI31nOQrdoONvwlbt/405J7LZ/0GJ4PIJNurE7
	6N4OY4WkbO5NcdlbPqTz5zfz1q7Zye6OIFZGrmqZEJ6yMKJ4F48vAfysUePReh0jNg3C+TRcbZF
	X68xUjMtr6uJxHr92jH5e55Skcm0w1hcyC0TdBGx45NY6FVCPlLrH/fF/av3t79/wwmzUDy4a/R
	gYLnM5jUCrXdYgBGmoXESvzeka/Nk7JC8Qou1eDXcwBkybdQ2m82fAEdIVl+8AtE33xOa9wgBDv
	PKAAkyYgFRjC5koOU7neiAc4a6ZLESxdJMc2OwuJ4Y6PFgwg36t8DahfVRFDERqLR+jxstX1I4n
	Y+BEC7GYJG1kWImSbMF1rIu/E52eqo2vZSjZOwYPpjG4ftTMNKQk1hI=
X-Received: by 2002:a05:600c:4ed3:b0:4bb:a60a:fc8 with SMTP id 5b1f17b1804b1-4bbeb90c4e5mr278656115e9.35.1796721183993;
        Tue, 08 Dec 2026 01:13:03 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bf478bsm55128645e9.11.2026.12.08.01.13.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 01:13:03 -0800 (PST)
Message-ID: <da957109-b3d9-4031-9d6d-480d5b810586@gmail.com>
Date: Tue, 8 Dec 2026 10:13:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hugetlbfs: don't update i_size and ctime when fallocate()
 is interrupted
To: Hongfu Li <hongfu.li@linux.dev>, Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>, David Hildenbrand <david@kernel.org>,
 Mike Kravetz <mike.kravetz@oracle.com>,
 Hillf Danton <hillf.zj@alibaba-inc.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: linux-mm@kvack.org, Hongfu Li <lihongfu@kylinos.cn>,
 stable@vger.kernel.org
References: <20261208-for-fallocate-v1-1-171b44e94598@kylinos.cn>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261208-for-fallocate-v1-1-171b44e94598@kylinos.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 7D501A0010
X-Rspamd-Server: rspam03
X-Stat-Signature: jtf6wpfbnr5scqxaxqmhgdowj5i478cr
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796721185-179741
X-HE-Meta: U2FsdGVkX1+hSo8nly7tsn5V+Fp4iHpKpQRYiC2JhqVi9wFSmj2FgaGrvu4PLZrRdkaZODGHlsmvhkrlgKLM+ZfOkxxFTMPumKwJSKjHBxUruecN+X9CEbUamQuwq8lusTrY+apsF7A3ssjh2tm9KAnQDacfmzcwmkxp5MOCwefVhp30PJu5VjdJogRdcsEBdhFnbokI3/pkXMD4Naj+6V2yRtkrzHPOUsz2NBmgtCr+nfboNQ6SlWYiUsrY7XHe+Qbz0VqTN8odEL7I18va+9wJ5WIgaI1z/XjBrU0bRuKYMAoZBUmEiHuBJcOjjg6UTSNYV7tQFsUTuDjq5SRMzBOnol1kFwan2c2g6Glrzw+1DHbrzrdJruxOfAFsmBtu+BwHAS61SA9SAuH5406RLEDEkEarjKZc7BoPxZRBea42kD5zZi5lrZZeIA6AVNYcEYEgpHh7tPirh4hYnMHlh+uv4979zrh+NIw8YgXb/VjyXorjqyek1VJsBT1b/g3ouipR6px+uc+84P8mC2MMZwpee36CtxJu4bk01JQVFXgN8pnMbPKl9tqRM7YpNi0ZjjisxfzSaGUF3ZBVMVLuftuJOulAIiDChcfHpiK876ccmtih9chVHm/8bNej5H553wi5/q4IlDk5JSApAEdEw0+EWrY1O1RSu4eo7+xfCeifBryo1f+kVzQw8VrkrGoLdF3DInlDumts9+LlmvmC7PWM40N6fm8WfiImFxTR68ev0WztnXo5BN9A/sR8rcYbk4rR7mzY5YQ1D9Pr5NWo3Wpow3MakSzHxrKfDC2KeLvLVaqMYer9u9IykT0rmF2FBoZ5k+Hjq3pwdGXslBMObHl2Byq0Jxr7HV4rGJw/PcNH/d5so2Yf16C6+KKkhSETG27bVL+zh20Md0zW/7cDAoh/RZHaNQiFrFhrGzH9QStZk7339dUYtHLwUtHBPvyUdsDG36XKfGgqbvJVcis
 JHew631/
 9JrHq9G104T0zxUyp+mqxIG5NhAHVjryxJ+DnQHXAyOWPvH0sww2EIPUj+5PYPIRnyaPNUWjrprP1kRyIUMxR9c9IT8rO61DFtzyFxuEgx2SCJyNKEsYEEx4aT4HRe28XlJlej1yVnBez13eLYGvXJ1JekoBhZEDM7zlvQxd4VYB9yLveMXyXwuOj7Cz4MVONyxzls8/Wesf7phsfdynZ/2LjwSh4h242sjjT8yiOfkKUSpW/KkzLAwri+7hTJrzLGfXjNMOiixN1qcSX85+H/Z3KrvQDH4d4bmAIaGxurigT1Og6lH20cvJOFUGW3UcS0lrEcvZNXPkKrAeTJph3msEUfGt85duAcU0qJBrdAxgOq2s1bsmtpQU6ns4Qw7rcuBO19tVy0TzBnRrjzT7sqOWwAroOzRGM1K5hof1Zvpjgbh94fpHlM/c/NiJg0+Tl5rbJqA74qRKyJOhxCJkeDo7zVihVjkGkWs1bK6CZ7FpoaPSnWlwAKXg8PfBjOx2phf/UUCPYE5ZmBPLcxaGq5FfIMGuydYLbzCXSNZG3mbPpgODYVi4MSoBjPTQ/HMCaSzkIr4cVPl1Y+XcQhbpJ28/akX+wMr8e1PgCbFaBWHpgYLPH9xq2ES1Ct8kfgVnQRjy3gVmzmUfu6sKd8LmKhILf4jH34II0tluYfXJf1pFpz16fKE9pSmlu0dsLcj149ZL2QI07/Bv2YZAlhdGxTuEE3+Szjob4s92UJoBpl15sfcHtVTxnBm4Wfv5PXi381d9DRrhxtsrID920uBe1JMpsNdVccxYVPA16u2eX6pLHnaEfe5DDRfD16z3KJpJuAC7R
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 5:43 AM, Hongfu Li wrote:
> From: Hongfu Li <lihongfu@kylinos.cn>
> 
> hugetlbfs_fallocate() returns -EINTR when a signal arrives, but it only
> breaks out of the allocation loop: the post-loop metadata update still
> runs, so i_size is grown to offset + len and ctime is bumped even though
> that part of the range was never allocated. Faulting in the unbacked
> range afterwards can fail with SIGBUS under memory pressure while the
> file claims to be allocated.
> 
> Take the error path instead, leaving the metadata update to the case
> where the loop ran to completion.
> 
> Fixes: 70c3547e36f5 ("hugetlbfs: add hugetlbfs_fallocate()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

