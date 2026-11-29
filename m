Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 664FC606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 05:21:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=cA9PV3/m
Received: by kanga.kvack.org (Postfix)
	id E5DF46B05B4; Sun, 29 Nov 2026 00:21:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DC1056B05B5; Sun, 29 Nov 2026 00:21:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CB05B6B05B6; Sun, 29 Nov 2026 00:21:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 694966B05B4
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 00:21:21 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id BC10780821
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:21:15 +0000 (UTC)
X-FDA: 85487008110.19.9DBD57A
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	by imf30.hostedemail.com (Postfix) with ESMTP id D134080002
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:21:13 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="cA9PV3/m";
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf30.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.49 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795929673;
	b=HluRm/+smQnGwkpzFnh22v+rejQgv3Wq2BIZQnjX8sW0NQ0OVrjf6kb1Y+7judFidS1oi1
	3a9eYhsx2lr/K/W//QQUPvVUgj6OrSXvfCZY67iepJ/hyl6PPq8wK/bg8ZpShvwzK1EJaT
	+2Mlzan7bENuZhGPps79JqSKg7vPuhY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795929673;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tuNPLna514MnNfWgIFPRzLfVh4jUy8r2ecqNbLBJ4VY=;
	b=I9szcMuM9WPzHwSyOKjdS58fRhZKApCVP/OnIpweVKEv2Fg5xAf7McqkxE8zwIPSsAnw/g
	zZhObNxYSK3uslZ4JdJXUsCFZdlap+S2KX49lY+IiTPZP7RBm3u6FVT/Vj3KlnDlf55LJf
	Q3Pa0+Cv8pqmzd0sQD5Dp8mvQAVYl80=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="cA9PV3/m";
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf30.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.49 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67dc7eb1442so10071064d50.0
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 21:21:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795929673; x=1796534473; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tuNPLna514MnNfWgIFPRzLfVh4jUy8r2ecqNbLBJ4VY=;
        b=cA9PV3/msl1XVlbktsuIrMB7RN6M3Ue6ep7+sCEQVRgQ+qiH4YeFsuQvpnz+Dr1w5O
         uX/9RPW1sMuOB0Ujpo6Mbk7o60Av8qLnFAv6V9ZKpelCBYsZMcCcr6vIsUhRG48CJCo4
         8sBePoNZs0io/4I4NBGSfvY/RjkrplTtrQxX0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795929673; x=1796534473;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tuNPLna514MnNfWgIFPRzLfVh4jUy8r2ecqNbLBJ4VY=;
        b=Zni40ZGaHOTeUw9hxWvh5N8m6TZqkckrV20pXnMaF9lqKCdu/Ail1yC7jn12FFzJz2
         RyzbI7e8sSHl0aSW2gfGbrJiNp+rxY28uywI7C8V67Zxn+ypf0xEl9VSPf0l46yK+jT8
         +WEcu7S0tke64xy2UYI0rISlG55ZpKNE77tdE5UCn3bXzekw0baAsVKVDomcqW7BEFWX
         1/dRs4ny145GIsq8SbwdyEc4RnRVyYRm5UdsodwpTSN2QUe2L3VldpTLxhpFO/dwGB81
         FK2tTvxtlVZj4FPcSEukY+wEWOrKy5TywsvXRAMMFqrXSpAtSK5rM3Tq4P3M/H+HK/BJ
         sA/A==
X-Forwarded-Encrypted: i=1; AL+hErH4dVl7ULiaRrydiCuYLjeD1qdMyxUmMTXuxXm0kr93cIZJQRqrufCrTxnNspDpt4yZIE03fX9joQ==@kvack.org
X-Gm-Message-State: APuU4Z/CLYsAVPxGrxc2eNhnruuXdqg2u7Qk5tpdl1A8R/gs4y35YMY/
	7dN3toVnxKQMk3T0pfaO6c9NVnwt4lMKXc+tprbgtnTC1+LuWJV+n3qbnNrTMKavXwI=
X-Gm-Gg: AZFdTZcd+GuhDMJSeMRqLa+dUyN96FUKctI2GU2PhySr/ruZU386ddDTUjP0bbkCOgx
	xMUVzKfsULJJ3ZvMe9+T2PauhjOPTpKDDZAcePaJf7wkOT/+UKgAfaTiRYysWwV4/gsRqbPH7Od
	ccaP8KQlvs/icqYppEPM12kFQrB3ksReAkjG1WaCrjxqzAfWBgaUBBuiqf3yd1eFgPHHFiNju5D
	23tB02+0fjjzzKeAmCdnZ5s6jjfpsEl50Wnftme2fXQkjJtHaK2MZOnKpPz/C+vFMiVob4PcxU/
	U7pbI9CHE2mJrCvdzW7OIdeYkXfhxarH8Xf5kGmKzGNb68XGj5UVum0pAx6pImF3mPgqspZ1juR
	RmK1fiE96wy+f5NDx0J9SNY0dbM/9ApV7uITtCLWbRS51jIqA5izUCHjyvkkjrkJlrLcC8QxSMI
	9beP2l0N97/F0lDXvcy8pTiqJ20NY0g15whY86AieXf8HjlF5Y92O+vepJaAO2udZEQJRASrnqp
	kS16bKGhgt8Sgr3QiSKW5x7PIUguqIHP6E94NWzhxLa/m2SP3QRf18gyZ+NQfdG9b/y8PM/Kz4j
	H/hgOZ25V7MFw3LtNaJvE/ZO57N2pDAQ43Mso6Or13MS476Bnb1aYghV8Smn9+x6cDxM+HUnhL0
	ZubF6jJ9FCJMsvm1equqE0dAMRTlY+dYSHWJlO9RXyVvNHNcX45HEUyYYTNM3s/PYuTo3GY50ud
	5ZetnHbE6a3ZEy8LOcllySO8sbDjq2lWQ4OtLwMZp9aU6f5Kimv0z9Z9C0vrHzuTb9Kf6KMEIKD
	cI3dSooCffdnt1wgix/mBY=
X-Received: by 2002:a05:690e:810:20b0:67d:b995:a5b9 with SMTP id 956f58d0204a3-67df442229cmr8870772d50.49.1795929673056;
        Sat, 28 Nov 2026 21:21:13 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df31fa545sm13546379d50.2.2026.11.28.21.21.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:21:11 -0800 (PST)
Date: Sat, 28 Nov 2026 21:21:09 -0800
From: Chris Down <chris@chrisdown.name>
To: Harry Yoo <harry@kernel.org>
Cc: Marco Elver <elver@google.com>, Vlastimil Babka <vbabka@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>, Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>, Kees Cook <kees@kernel.org>,
	GONG Ruiqi <gongruiqi@huaweicloud.com>, Jonathan Corbet <corbet@lwn.net>,
	linux-mm@kvack.org, linux-hardening@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 0/6] mm/slab: Support selecting slab hardening features
	at boot
In-Reply-To: <avdbfEfQHpF9Ez-e@thinkstation>
References: <cover.1794506262.git.chris@chrisdown.name>
	<CANpmjNP0cWB_670hYj7p+Dd=do1qEu4XHeW+c7sTv-MXi0UBTg@mail.gmail.com>
	<avdQEBP70kK8W7d0@thinkstation> <avdbfEfQHpF9Ez-e@thinkstation>
Message-ID: <awu2RTwwB194e532@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: D134080002
X-Rspam-User:
X-Stat-Signature: zcozfgwnth3hb1hpik5a6obuua33j19t
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1795929673-754470
X-HE-Meta: U2FsdGVkX19wcgzqZDeuk+d3A+KuSzjjXRuCoBBccNCyz9rM5nVt+Q2MctumYtap7k98FoyTR8tkAYzLLhcBfkIh1P4VMEeT3zFHdzhjXcK/z5/qwhgAUAqZ9+yNKvMqqQVFwcN4G186GUnFX5ay8Hhouww8aslbkadmL5SP1Y+kFmNYbDszhzQV9MT1bMHlJCK48y7oK+xUsMPsBQSGq55/oSHtSUmcnDTGPDewLgf0Xa+Sukdpcno41f/6VdvD+nMi9j+hCmTLu9ZJmz2n0WZ6oJAl4vrbtBEOFGqcgPxheWwfzBBkJDOP2yGUd6fIjPJwAd8oSuZVtGUBkQA4A4wcsayagMw/flsYc0qFSRixO23dXab6eXgaM2Y77ShJJ9uR3XnZBntwzkdx39shwwv/JMkLapB8krTG7fnyJHYxt9ZcgtcNltrlJXT3hEmHOoY3Ley6x6ptuCFQ8gpJ90+uhBVsipbnRkddnyRkP+gJQoFPqihOhLk4PxrdPKtntDctuhGKpAOMHk4LJPYqH/YZZbaz1DpAc/5Zjhg2hLwUkEkRiJE7/8iTl8oVfavw3RYhE1wfLlmLDiyy2Abu6qwvk+rPmDm98DSujU5OIvMBc6W3QqCml+kuuUGKJnDRTb/hZfiupO/OIuKWHNUogKBBYJiMs1aWg0lYFrm7P0k2aZVyFu7HGwcsduB0Rz+lK97yWwa9EAl6QQAA34B9RqAuQvIA43vVAkK0EgELqC+OhiVREaZsFR6YF4KOSURWyi7+bKAqHEz6Koe/tOcMmSYk/yM2zLGvRIymeAAInKRl7O7+SGw3roaLs+TUMQxerQ3g0Y88AeVO8GYNCff2pyJ74vZJsYmKNrtnPkwKNPNvpcKKqqDne54gjFPvlpoZBTTuFkyD/Agl3sMCSWtESkMW7N9pSRsSZL5qG5A2hHcN8Rti6FSEcher0hD1KwRVBDy2fz6uNKf+GnyVF6Z
 L345adLC
 OotARk0dDtol34SvzVw7VpXAYITg6317i30NRR1pY5Jv1OC+NUHTQfcTN6tDzuaMGZVsNpp4dbVQ4hKYW8xtYFthL8xeZ7BYzNzvhAJqF8O4N4oHxVMlALHKr7LNwCb5wUOhbgZMoiKymlA5Il8vo/7hS8F4a0MB7qL5JaIloM3xrx9DgaLnj8Tsa4V/ADldR+xCt19f3v+vc3VKhgMP/lynAYTp5pcwO0knY0B1Xx1Og2H2d4ZUHL8EW556VEyxtQRhYnbkKgEdNrv8yuQ9OSQ0hQTNoa1gb2h/ml1J7O/JUY+I6CFXpyL8ntatDDk6TrJf9jGlW4nGFnSw7pxx8QPRAZRLu0scFeRgMvz8MgIbkeZQw/yvkBY4WSHHmYE55enOoyH0alS3KThStr53JVB441E2buR9eFqpqlI13IGpC8uh9SVnHXqzv9lg+yWP0eufRGodRZfgd4xcWTYkBV+B4/asnVxAqeSTz0Dwul629voYe/iixS5BViBfaan0+A7wvtOmkoUg3DngG47tWPchHH/KDsLwAX9O+35V9XZT6A9wqI2j/ygPhW6DhvXUPZjs6nWK9Ex3wxf3rKVN23rgL3DNoyt6d4FUp2EYZEFbwRRy+69KmBVcHtlkD71h04RTA55fe/MLTAxg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Harry,

Harry Yoo writes:
>> I'd rather mirror hardened_usercopy= instead of mitigations=off.
>>
>> slab_hardening=on (turn on all slab hardening features)
>> slab_hardening=off (turn off all slab hardening features)
>> (Otherwise it is determined by CONFIG_*.)
>
>Should have been CONFIG_*_DEFAULT_ON.

Sure, I'd like v4 to take "on" and "off" for the buckets and partitions,
with one SLAB_HARDENING_DEFAULT_ON for the default, like
HARDENED_USERCOPY_DEFAULT_ON.

>> I hope we don't reach this point, but more fine-grained control should
>> be achivable if it is indeed required.

Marco's list syntax also gives us [no]buckets and [no]partition without
any extra parameters, so v4 will have them too. The buckets only cost
about 1 MiB by your numbers and the partitions about 18 MiB, so a
memory-conscious host can keep the buckets with slab_hardening=nopartition.

Thanks!

Chris

