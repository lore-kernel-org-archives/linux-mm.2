Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F2699606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 15:02:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=pfMx6kx1
Received: by kanga.kvack.org (Postfix)
	id 1258E6B05B0; Mon, 21 Dec 2026 10:02:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0FD6B6B05B1; Mon, 21 Dec 2026 10:02:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 011E06B05B5; Mon, 21 Dec 2026 10:02:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D599B6B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:02:23 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 508B81C526C
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 15:02:23 +0000 (UTC)
X-FDA: 85568306166.24.CCD6C8F
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	by imf16.hostedemail.com (Postfix) with ESMTP id 3E79618001A
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 15:02:21 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=pfMx6kx1;
	spf=pass (imf16.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.47 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797865341;
	b=IZdLXQ1bpHhRtTYvM0ZOrzVs79vQaPNp7Uuc2pBH40V2G8+CYBdcwCvDrxv1Nie5X+jfm8
	hGkKx9vQiJHWMraDQs++1T9CCcG6CNsbZGKVSC5/Lv43lv1bDg+qPFXXntYFvcT35rvoK5
	jkFX+Tqf55LKLu3donIUg3MHjf37eJc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797865341;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9c2HiNddAqetaqsZMJRKcL4AdMZQWVHy0VYU0n0S808=;
	b=pvavKfYgwZSL/gAzM+gqzWh4GKRMl363TcjPbcaFGOKl3NmQ+R3U2gAWpadzCLuL8F9G8v
	sSH/2LHdFdnY+VXS1U3kOFzqBMSrtN0foRmPq+MLG1I+D4gWZ5jQGjBKLo65aHOPbolq03
	2Lz0ePp+oEISkt4XaV1xKlVIPnsFaMo=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=pfMx6kx1;
	spf=pass (imf16.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.47 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso732981f8f.3
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 07:02:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797865340; x=1798470140; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9c2HiNddAqetaqsZMJRKcL4AdMZQWVHy0VYU0n0S808=;
        b=pfMx6kx1aqmb0hmohyJ+0/5LNsSDKN3mU+36fk/8Fmup4f0n2eOR9xDBrLy2BPVQvE
         wXe7xsprBg4wsulaSv1ykpqyqbnVWd+1/x2EfxSX+Ykt0NqHmOhYEOWcbM1obfvUe/hA
         J8KpwmgmLVEj6xPDBzVdqOrbSJZv2EvO1d674=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865340; x=1798470140;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9c2HiNddAqetaqsZMJRKcL4AdMZQWVHy0VYU0n0S808=;
        b=kJw8Ik+F+u1Zey7k9ESaZphlee5fQbD+FG/y3XEyJzVVRyyB59SKxQRHa/l2jH/KKo
         mUJstNSAnWrzOCZYxtXAMiGj/QDsElb9Y+bBDGH1LTMU+oyzDLIeSsxe63bJTVyVD1jM
         NlmyQZJG8Rc3ey16JnuyZNfUMwidQqDBdlgsswmxQMw/Eh/dDsIXSH4sVNP1ZtscU35d
         mN8i+TvE22cehLwIeG8qUm/E/TedCh9NLeGO10afQpwex+KQA1A8I0g2DTl+ZIp+hj5k
         W3ggwN0VVbrOQby/rcqTL+ucTQV7K++W+kaIln5/8Cr3Vzl44VxAAqChHuZGlRAwTJZ0
         B8Fg==
X-Forwarded-Encrypted: i=1; AL+hErEW2zf/adII6CVZDTiLljhEH+qio47Y24cnW7x7p7byaBHBAhoEaSjt51UL5i6Yj3e8+cOpgJKH3g==@kvack.org
X-Gm-Message-State: AB4q+uEZh1jT94xFrZ3ZUolY5+WOYFj8SYuDr1pBWTVeGIPdMWVe/77u
	ShCkuL5hNJof7wzzSIwOo46x4JulMsA3JXi5Tt/vLGRctesy+tULo4bLsfAg/b7sD8U=
X-Gm-Gg: AZFdTZdLDrycHHVKnc/1+GanyG9EqcKYZj9Jf5SP9CYQ0TR+i29o/gyO+lLEYV9z+uf
	rhh4Rt3AGKhOv/xh/CQdf65Mgv5rEIlY955YksKuO/jB3oIf2JB8mWOB1kc7bfjU1QKhwgc/8L4
	+s3SEPd6Nl7QU19AV+Wpcp1ChqEaljVNSmMPZBhbedmXTLIL5o8c1Ejap2WxWOCkovyYOzudwDp
	DJAeZkEcLNFee9NztZJM43JLcqkYNpfJhEWXkLvKsVAXnVmZ4XqxBE0sXuh57RnFPLoE6ya/4W2
	imVvC5MAZntbfeMMwzv36X7mhgSw4BepyaSCVIaqsJBErQV7jWyaoWt9nsyabLQxINPbX6ydXqS
	NTPbEFYFuCR9B0u+8mrZhg6k7OYZ8JGbAM9Xn6ANi2vAdQOQZDswRVOzBp/YiQTakvwlw4W8/ir
	I77eSmv1GKc7cn8NFl1ZQR6i9gg+hz9cKZtyRE9y4pWuX+p7QG3ahk8tP/H+YXv56SD0J6pBu3R
	eL9P2E8mgY3zAhFYm3sexpUYeNksdO+cn9FsPBaojhn8dZo0/c/0A4J/Ct2bGFU+lNsh5e3kufq
	dOAruaEeOnwlqlh4VLFLbWWNygZjQJeCmU1kyDirVkyx+vLc3M9dtIbaawP0xlxhZ17GyS611Qp
	2evuWS6cRgl53K0TjSgPVUDM81rZtgcDgfpWYM5ln0v+gknjvJwy0f5aKtPlAZgbsOOwLtfwcuE
	YVLOvDUkCgyUFW1YjKE8tq7TnHMWiHFDt0zAtNbys8bT5t44naqXdIzLZCCDujENel6VXz7tf/p
	SbFAL13cQ==
X-Received: by 2002:a05:6000:184b:b0:4ef:da14:d2a4 with SMTP id ffacd0b85a97d-4efda14d551mr5609080f8f.11.1797865339869;
        Mon, 21 Dec 2026 07:02:19 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f46147sm17848209f8f.11.2026.12.21.07.02.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:02:18 -0800 (PST)
Date: Mon, 21 Dec 2026 15:02:15 +0000
From: Chris Down <chris@chrisdown.name>
To: kernel test robot <lkp@intel.com>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, oe-kbuild-all@lists.linux.dev,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/8] liveupdate: expose incoming session state in sysfs
Message-ID: <ayk_dwokAfDX6Mvf@chrisdown.name>
References: <5f91ff4300bb8c7edacabcd5e19ae727aef5896f.1797802756.git.chris@chrisdown.name>
 <20261221121842.6RpCe6Ib-lkp@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221121842.6RpCe6Ib-lkp@intel.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 3E79618001A
X-Rspam-User:
X-Stat-Signature: m8y6yujxajeadimqp9sco1ncdrgceihf
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797865341-265740
X-HE-Meta: U2FsdGVkX1/8tyA7+xdCFfsJl0qvfkyKET2LlB6ZcoFWATX8F40ny1TROnqFJXLdPTjmNxsX36fnLO8p8pN9kdjrJn0QlQgQ2Mh17Key/w/P30v1VLt7kA14s3Eb6gPahQ2MWGsGyxqN2cSmOhblkw+/hFX0nR9FDUvL9/qk2yTRnViwwvgPKz7f6hTPOqM+N0vwJNGq3qoOQm3VBsruBLxXluT7XXozKuSuOQoCKm+ieN5nbfJR9OTYmXdtp6c+8iVAMBG9Av6x2yOuXysSpB29ZUkMVjTUx+/9x/Wt7oFKwH7fHz3Z66PeFqBqdiBN8EqLuN2jAuyX34qNKNnHNsVRYqz9Z6VNG2RtRoTHEwp5dhMT30UczT+g4FuMQJHl4eVXKCZsf4G3TWCTIBFG8A66QNIKml5Scn6fSUuGxv3c/Hyw8FC12OKkz2BP6PClwmcsBLpdv77LD5wEocYA45fM5+/MHMHr/PK3E2v0f5JDWk/I9pJ04Glyly+X0J2qcN4VMsXldkg0wfJrPARH9m9KATeKV0qSNI9Wpb4GwjH6R/BV3vdlOvVJYdEP7BqFYHDZlzaz4a7+mDtsN9Nc57pYkXqsIU1fOjUI/dnUtQ3R2pVSOgcB0nUnxaSaMZoqqVVuZQJkMRKE6Q4SRMS3svG2RuhL1ASz9TWAyS8L7U0w5a4Jqkb7TXJiycxvqlyfPcKgxEGcPday5YEDnhSXJt5w+qvUj/Vvavo0NnKs/zk6cjWK1kXMZ4ycj17l+nDx94ps/+WkTxa/iDDg9ZdBH91YqVMTsCy6P9rMsLz4Lh5VRKWdiVnl+CqvSMniSgdS+W9yaTamzCe4DYQ0juJ+oB5DOSfumLZliwC06nFqE1YCuK5yzzg/Lr62uKaLF+WG34bcaHumL0JwGkf3O9HdlLB+NgHvSJdsWtG3kgCk4XNeXMxAKv0ptt3Yot+Ceu1NnlGISyMTmUw3roOuXD3
 WFyYwpF9
 Lg1FXimgmJs/israPfK6Ap+XVV2bjMjASb2i5G+ftz/ngV1SGUN3kMP7VzclZ1c6emrlt4ToWx1nYHN7QNIs+UIX98+WqiwLHLT2aiNNoihP9kmiE1L5OiCqryjoEojqSk49eZlQ4WEjIJwh8o9lYBsuwpLVEZs3cH+0Y6fkCoZJ4n+5gL1pd/uZ8OZthEipKONnZbTIkbUdk+MqP+xn2ZsXyNYPxMel4OxBZrahTrtoHnrnZ6I2B5bekzUwHe8ph3wnecwz4xlSrLWmvHlvZR6+rlnmc52ESdSG1MORTGF7ot3xNdxK18TF2Lp/HtY3f99iNH6fcBrtTnvUTDz7x8kw0yT17ZGdruhhidmC/M6gR3K8YlciCI6WC/IVSfmXRfRyehpX4xoncb6saAgQqDrzr4p4aYm+n8Rg2FTS6zwx3Jk9OYXmNhpnqarG+Ya0KgTwa4J5+EDfMnDbDG1EdCAmsitH6wNETLPY3m40URszIK2k9U0lT8SwD9UeT+K3W/TrKwmMJZhntEYpm7XUvfWP0HiPBopsOFYup/SvXMJ9Ih78CMX6Kei53SuiwLB77QUWLK/vSf+MT0jzEu+1IQHw2rK9Px3m5MvAuMjMYUIxLifIG+qd0AgcM7TBelHBoG3YJ94vHz/oeME2nOh2/7uwbIp+F0YmrARrg7xDmIRp1QamG+waPB4Iyzt0ZF2Bcv6/u
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kernel test robot writes:
>   Documentation/ABI/testing/sysfs-kernel-liveupdate:10: ERROR: Unexpected indentation. [docutils]
>>> Documentation/ABI/testing/sysfs-kernel-liveupdate:10: WARNING: Block quote ends without a blank line; unexpected unindent. [docutils]

Whoops, the list in sysfs-kernel-kho from patch 5 also has the same
problem, so I'll fix both in v4.

