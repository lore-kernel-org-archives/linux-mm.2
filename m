Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 23774606A32F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 07:16:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=JBW8tU9t
Received: by kanga.kvack.org (Postfix)
	id 06AED6B00EF; Sun,  6 Dec 2026 02:16:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 01C566B05B1; Sun,  6 Dec 2026 02:16:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E4C8F6B05B2; Sun,  6 Dec 2026 02:16:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BA84A6B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 02:16:24 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 4D10740746
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 07:16:24 +0000 (UTC)
X-FDA: 85512699888.06.9F44DF8
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	by imf26.hostedemail.com (Postfix) with ESMTP id 54A79140004
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 07:16:22 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=JBW8tU9t;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf26.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.49 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796541382;
	b=NvWmUhyqWAnV58OmrEnjZ5MD6eWJe8EqT8W2ALadoiIOnEpnZ6Zoe3CKm4PhaO4yn20lxz
	5n2sRwceVO6DR1BV0Eu5RqO2l0bT2ZPyNosHnu4GIv1bygGMmxx7CbVExVW2j03tSzntTu
	ttd5h6KkGCPlDmoJhz40N8iMb1H7zbk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796541382;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3jy+d9FZRTnP66DSQpvAjTNyGnbWkyPagcLfT6ZCItI=;
	b=jE+qsZv/DuYsPZS0X3RCjfFx+KY0t7/GqMy7pugSBsaoUjBNJXAVOpte0zmLVI+ahfIhaS
	HlcTMMiOvo0sReAgBsgKerTj98mxDm8uVnTcLzR7cEQw4+XTt17DhzGG0IaAiW2iIc2KCQ
	QWWFWVITJjoQMe+0C+VOPHpH8CszEXE=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=JBW8tU9t;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf26.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.49 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so2546588c88.1
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 23:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796541381; x=1797146181; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3jy+d9FZRTnP66DSQpvAjTNyGnbWkyPagcLfT6ZCItI=;
        b=JBW8tU9tUCgqsy2P5iJlqht3gjmK0hPEXzjoYgzAlJ8bmFB1miHfpP09y/Kmg26In7
         nOBbK2OSALojvFHyj8i040Oyg7+sDxEGNCcOB75YQfMG3EZBY4XBlckDFH2WpH+Iz982
         eIb3sOrZh0qbvwLTY4PUxDKGdeTbouc0Mmobg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796541381; x=1797146181;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3jy+d9FZRTnP66DSQpvAjTNyGnbWkyPagcLfT6ZCItI=;
        b=gwP71ktzyygoFNNTYmduLPaJzEXa40Wekgib3CUQjQd+srNyni5/tnN5fYg4yNSB3e
         0UfaB2UQE8BdOJdaSsLYo/iz9kdY6OTeFU5s7HpNUP52yoptwrwz6+yUakDFleTrT2mS
         1cw0LXDsbTReryezqU3OBu0Zi/QorO6FRFW8T7Thxh7M5AZPACjLhnpQTlMNHtpqdPwm
         zbatl7Cl/yt63jl6D2iUOnGhWEE3OWs0HpSRpj47c2r3GTRmHvcJnm1imho0oaxJcMOA
         5dXHBuMtWaNHByLODs8GG6RG4SI0O3+IKnGpI7uKnsqLAZfhp5xcbqBYmlzPd50JDK7S
         koeQ==
X-Forwarded-Encrypted: i=1; AL+hErFthhvcClN7yk5wXb/hgjb0I0xHavXR4YWYdOjULEVw62rh5st3+4CkG6GdQXQghWoqTWhkpJfgPQ==@kvack.org
X-Gm-Message-State: APuU4Z9zBnhFHKKBjdJMb2jW9Alm30aBitWe97n3EgmaxNyaZpJshVA/
	NUFfa1VWNnbYSRcFaERR4RZwF6bwoAjsx8/FEu4E9/oG6hZDwvhjGkcdH/gbO2EtiA==
X-Gm-Gg: AZFdTZcgJq1BoxkiVEzxtLbXq7jwZXf18By7b5sQgXBFs8XD5YxHP7fNw9+HwV/DZEZ
	wYmh3TZYJZQyNPZMhnO3dlvR659jGgtqaFnbsxXVnS3lYBXAWrdphJO+aljwk9Jvkypv0L7OHYS
	mEWI88pvpzGlJbyRwxAMMCzjHebJqWDtC5AxTe4y7MDlgA/Zc7Owinc5dFBOFOydGm4imYHRJ0n
	IFeJWJH8klAPDXcyw6EVchrtSDnFMJWbFGZBDOWnp64jHwacoybB29JOYQqtJEpjrQlAdQxlLuz
	yG3HkxoSSryxr1HJW3cw3D1rWxWfcFHAmwNTaTnV1BvgT+ON8ATA0pLySw53TgBtHPsfuWK6Vsf
	qIpTNlmBy8JAhtrUC02GYbtGODm1MBM6/yDnfVkU1J3o2t8iKMMI15u3itujDe27pzGBXarEM4w
	W7kpzYzjFxd2YNCO+gFzfPUZVxAa3OyT0GlDdczjHR6rn+WhpEuz34dId4lHH3+KcIc1YN8cmak
	FEohCsSzn1PVZCZOW/W1sNWXUrNFZCnTaPtxH3jABxQ99+AE4tdn7tuhui/+uZ47RV32o/rRho3
	sJpCz53BPia2mSPH6nXJE9pi/0IkhMzBgspt1x2qB1dvB8whkcOWlOO6uu9iOXgmu7z4
X-Received: by 2002:a05:701b:2052:10b0:1b5:cae0:473c with SMTP id a92af1059eb24-1b5d712839fmr6453769c88.33.1796541380953;
        Sat, 05 Dec 2026 23:16:20 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d04e7sm23610082c88.1.2026.12.05.23.16.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:16:20 -0800 (PST)
Date: Sun, 6 Dec 2026 16:16:17 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Barry Song <baohua@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Minchan Kim <minchan@kernel.org>, linux-kernel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-mm@kvack.org
Subject: Re: [PATCH v2] zram: keep the hot statistics per CPU
Message-ID: <axUK_5bEhkfaJo5d@google.com>
References: <20261124001128.7408D1F000C6@smtp.kernel.org>
 <20261206052927.2499698-1-senozhatsky@chromium.org>
 <CAGsJ_4yBPX1f5rvrcN+OMdW_S+tcWB8A+6533pnn8PYq0HqaJg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAGsJ_4yBPX1f5rvrcN+OMdW_S+tcWB8A+6533pnn8PYq0HqaJg@mail.gmail.com>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: nst9g1spj696moyzcxjcqqaszccxg9yq
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 54A79140004
X-HE-Tag: 1796541382-670760
X-HE-Meta: U2FsdGVkX1/SvI9D8uvZN7B0qRXhNEq8b0ck0ngXakdrL/GbUelUqZoyobwULqq1mPrthbJQpZcd44EYKpc814KVVCC1HsnZiM0ht/YAibmO+f74kV1N+pDi5J1HMtf7Q41b17iW4deTj7KW7KzJvW6Q6ApHDxKnD+1e9f+PbxJ4f5kdXIZ4GbNyThwEcOHI08ULHb/eni9YsuZrOecc+jh+ZoHIsAZsbLAHZ8VPjtk2J9AvLYX/i8z01nQzaiZSEUyheSTkDXLOYXdjN7c3B9fSaOg3yYPN/dnVSSxsHDTL2vevYpAWM4mH+qcfsjbKF0ITQOu/i/JAmjmH6ghc9YALw0vAJJzhP3IAYOmO6WO5SZI/4gbiSqdENeUnrHbA0OkQyT5Neva5YcYzeK5cY04AewOJpYMG+QXGwlibqaXgc0aDlHh3fAg8EPEiroPqBkcY5Z/6e7dm03zXPzhA+eIt2aG5O2rBiMwBYgUd1SG3OuxTnJoH/akDyy/JvQM4yoaOGaJWN+aYnlIWPeAPLBm2YzIiYnbpHwaDK8otocJtOAnyeSLKVjEdhQD80oLXExevfUtxufzPdb1B50ADNXAzV1C6GN4f55wpXTPCXXzURasSWzRh0kzxfWmnK7Yb+ZTLWh3CyD3lyZ5/Zdks2taytUWLPeiNRj+BRxWf6raC5puXVV3hIlRFhn/Ef33yciE7nFUcBc51cDGrdpfyR+KXCdJ+hC3CasNJL2wMnv98JsRNq2JCt0Ju+nfUIbqN7q8q+EZYen6bwPTHn67iesQN3Qf7oJI9sN4zMCT1bIT0ijH/zHROFyP9DlGI77UKFCgzxcj7DACP5fVlU+tqF75sRSJbt/UOEW7e4mK5Jf8N/i+SC2fb1Koh/j1V1cVWGbJ2WkgZu2tbEU3S1U0MBRPx+p6+lATFyUh8IM8GMBacTCHp2GKY7HqKdAaZvotPPi5ALWs+1FApfW9KbE6
 +AnwsTlq
 MUUBbNUQm+nBVmeZv2atc0EwHnpCLnH9eVQPMKBkE1dhHPnOLN4yCxXLcbwJc+bLm71tGQFWrjH2rFema72olSziaTx7RWg9K43+sX/LvHfWY7Tk5fCKUOGlSAb5eCPKDOEWDHhz8MB1MlC26uKMjMYhb3BElkwedgsLK32abBqpP029eLXNizGpdkIs0SydfIpjgoGjM6a+1nstvZIfRc2bV/vg3oeAbE+O8XP0O2ZzyZAB50uwPr/fmjSGW1jQe9yfVz+DdXulZc3/hRGigh/HtpKc9fDIayysFcTae7Sze7PuENBXh0Kfl5JBQHpNVWhJMrI0bqB1K6KY5OcFNIJdgYPQTwnnlxLu4umG9CP46cnZ+jfiLJDMQ+bjkPiolUT4NLnZ0quAqi79Qlt4raqDe3+H2WRyrziaMkAkklzbiaWcIizgoSlnDAajgmVls5yfltM+RUPSdjCUNwI4NSBNDdYIUrTz5Oe16556KXZF7UsqD6IsL232eHjNvGjhjNPaMFCkGVOb0blhPTupMI7Fh3EaPfeyEoDs2qWbH3WeI6ogH+YYvows0UMXl34RDTcaeMt5LAKKjX4Y=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/06 14:53), Barry Song wrote:
> >         ret = sysfs_emit(buf,
> >                         "%8llu %8llu %8llu %8lu %8ld %8llu %8lu %8llu %8llu\n",
> >                         orig_size << PAGE_SHIFT,
> > -                       (u64)atomic64_read(&zram->stats.compr_data_size),
> > +                       zram_stat_read(zram, ZRAM_STAT_COMPR_DATA_SIZE),
> >                         mem_used << PAGE_SHIFT,
> >                         zram->limit_pages << PAGE_SHIFT,
> >                         max_used << PAGE_SHIFT,
> > -                       (u64)atomic64_read(&zram->stats.same_pages),
> > +                       zram_stat_read(zram, ZRAM_STAT_SAME_PAGES),
> >                         atomic_long_read(&pool_stats.pages_compacted),
> > -                       (u64)atomic64_read(&zram->stats.huge_pages),
> > -                       (u64)atomic64_read(&zram->stats.huge_pages_since));
> > +                       zram_stat_read(zram, ZRAM_STAT_HUGE_PAGES),
> > +                       zram_stat_read(zram, ZRAM_STAT_HUGE_PAGES_SINCE));
> >
> 
> I'm wondering if batching multiple counter updates and reads would
> help further, along the lines of what Hongfeng originally proposed
> (with the code adapted to Sergey's new implementation, of course):
> 
> +     stats = get_cpu_ptr(zram->pcpu_stats);
> +     u64_stats_update_begin(&stats->syncp);
> +     WRITE_ONCE(stats->pages_stored, stats->pages_stored + pages);
> +     WRITE_ONCE(stats->compr_data_size, stats->compr_data_size + bytes);
> +     WRITE_ONCE(stats->same_pages, stats->same_pages + same);
> +     WRITE_ONCE(stats->huge_pages, stats->huge_pages + huge);
> +     u64_stats_update_end(&stats->syncp);
> +     put_cpu_ptr(zram->pcpu_stats);

I suppose on 64-bit this just saves preempt_disable/enable, as
__u64_stats_update_begin/end should be no-ops?

