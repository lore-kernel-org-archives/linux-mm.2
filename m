Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5CA05606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 16:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=LjMcM7d5
Received: by kanga.kvack.org (Postfix)
	id 4C9436B05B0; Thu, 24 Dec 2026 11:50:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 479BD6B05B2; Thu, 24 Dec 2026 11:50:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 38F756B05B3; Thu, 24 Dec 2026 11:50:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1F4536B05B0
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 11:50:07 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9E994808CB
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 16:50:06 +0000 (UTC)
X-FDA: 85579464012.07.7480822
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	by imf28.hostedemail.com (Postfix) with ESMTP id A44FFC001D
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 16:50:04 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=LjMcM7d5;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf28.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.44 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798131004;
	b=ttrd/jv9mAEU4mRG8vFZJhzdFMiOd8p2FSp+bKGfR26+Gb0VvS8UKU9s/BoI1KE9ExLamq
	SSpR2DVGwW+xHDMf3PAmItATMZgWO2AT2kUXKeg5VncQNIANzXSBLeoMqjHuEAxqNLKXuF
	ldDbFLBKz8LsFVDBB+4HBUEKvLjhqec=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798131004;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LmhoNFehrsoOn9rr461BINkz0qKY0IJ44OTj9Q8LuHQ=;
	b=Sd3CpH/fNDhEtv9NsIBJK5BEzY2pAn9wr7vtDVrPdFNvcqvS6O7je3MYoL/0DkuxOeDit/
	OJknbe0UkCHZ7v3ExPtPips3U81a/PtsSP5wLKCeP4d/kGms9OFuN/V9ITkeDd+k9djnNA
	OWbcKRle3xbjHT0gzVO+QZGULKjIgx8=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=LjMcM7d5;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf28.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.44 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so20608715e9.3
        for <linux-mm@kvack.org>; Thu, 24 Dec 2026 08:50:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798131003; x=1798735803; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LmhoNFehrsoOn9rr461BINkz0qKY0IJ44OTj9Q8LuHQ=;
        b=LjMcM7d5aQbtiN0WtTT2ZhPM/ZLRsg/tV6PeXqREA/eVTa+Zh1REDOWMCqEoWJKkqU
         UG/UftqBzbxXiZGpDd3uS494U170SBofK/BqbCAkU/WIYgMQ46aVniX9VSHKzTbZ1wJ3
         842ZUBhr8kJS7ncY8TUW0ERHR5ei72gckliWw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798131003; x=1798735803;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LmhoNFehrsoOn9rr461BINkz0qKY0IJ44OTj9Q8LuHQ=;
        b=PiZSAT78WKNoC3wcV8r03Qm3TPUlah2UNDhkmnDnRNTuF0y76mlYksvoVBk656bpWx
         4jUDuaTgkVl8rWkYMj2RcfP4atM4+stKEWnPxLoQV+wu+QjNi9IbG59BWo/508a8JFbS
         +AacYGShsOqT0PD4sK9oW+N8rSHewGNR90+VEQAFKO+bahfze7+ku0AOPCiMGNTuc3ax
         JlCf09Qory7lIWTqgfPlHWFBc/zjxYHpRWJOvJ5CSLhFfPBDOSRORZxJF9hXimfW5PSd
         HqBj9SI/rEsgnnKjaSF014xEIHGYSpMreYR4q8MH8jFIc3uHu9jpJY54jifDCfjPMpWa
         2pBg==
X-Forwarded-Encrypted: i=1; AL+hErHW6Ll0+D2Nwm/sEaWr9LTyds2Iw/eRDxT4vFol0Rqlacm6RJDT5m6yvYJxCbFYyCTIPan+WTrGAw==@kvack.org
X-Gm-Message-State: AB4q+uGuKmoicTnIr0X+A3nXPPOVQ63PQ7F8sYSWVHw/Z0BNM7CEJBWF
	8AiuxN9qzVT3ESuga0FtWVNRh1WhA1/q5gO4f7q4rwvfbt0L+ZzyBpWTXnDC515ssDY=
X-Gm-Gg: AZFdTZfeTw5j35EkpyCayYfDq/dTVvLTde7WqfbdiCz9nX0bcJaoRxmxAd0QFK3vViK
	LFcm4NJMnUt6OZ5ATU5klp2AoKTttJod5xhR/RY6r9UcF8OsZHhD1Iip0oMEfPaUSGNLNVWB/Xx
	aVWMbV4ALrJVW03ip2yI419nAvt8yc2yLpf9C0rfqIUk0eGD8XhzZMYByYdsKP4RqHAgdvDH9dS
	2vDVZKjX8Sz0VMHCKhPDJkE1uVog6A0Q+ECKy2NPB9ZxfnJh757SQO0JKKHRnXkAEr88bFQqlkS
	gjXTgogmr8MoXvvzNxKL2Z5XnBvqVTwi8Lmr3aVAFZ4n8IVL1NS3qpCjvOfNBovyey7VFgK3RYx
	6ONlMM1AY/t4lKyXvOn5n+N7R9joinNmuXnNnK0Tz/A2HFMNNWoKDfqv3i4VTWf/nueevhc3geo
	XDSO50DwFyvc0L7o8I1Rkda0SUY29m1z+VJBWx4CbACfxp5I3mQRvZFiCmaK2er5ey5HXs1JhpD
	UQ4RwU+NV5NN2W83/0IdhHSGrOTsR3lrPp/kifPAJp8NEPzwuhdr446Im80/+jIdEC5Dz0by7Hd
	diSExUKz38bsQrEJ0ATcb0M6T1nbE+GNUOFFb8oQqgUXDz9R2iiR6UH4RNap2uizIIvYmDJaws+
	iepqNr0/hnyr0GckkRgctcOu2Lr7Pg1wOEdyGQ7OiOZCBMjrcx93wqpIzVDIFQ2Tcfj0vJgev63
	QEIcRLYr75UlZ+npkQxSvzis1ula469UrOqmM4F39Jf574nf1+QmqRTx6ZIuKeJVJPRqRfrvGLp
	PLARjbmEMhR
X-Received: by 2002:a05:600c:4747:b0:4bd:8348:62ab with SMTP id 5b1f17b1804b1-4bdcf8c089emr167994205e9.34.1798131002176;
        Thu, 24 Dec 2026 08:50:02 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a06::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm289294025e9.10.2026.12.24.08.50.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:50:01 -0800 (PST)
Date: Thu, 24 Dec 2026 16:49:58 +0000
From: Chris Down <chris@chrisdown.name>
To: Mike Rapoport <rppt@kernel.org>
Cc: Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/8] liveupdate: expose incoming session state in sysfs
Message-ID: <ay1NNuagU6l4kpw3@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <5f91ff4300bb8c7edacabcd5e19ae727aef5896f.1797802756.git.chris@chrisdown.name>
 <ay0M5s-LZdaBjXSP@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ay0M5s-LZdaBjXSP@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Stat-Signature: dq1f3nbyziffrznmcyjty5ipz7nkf614
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: A44FFC001D
X-HE-Tag: 1798131004-406810
X-HE-Meta: U2FsdGVkX19Sbt8cPidTmFyidJnc37WF+1t3sd0jJ4PMixfqVWYhXL1pCV4IV48IO+I21UURV0cbiACWwALC/D549I82n0ZBE3/fJjbIMs2v84Sfrs1NEWdTv3svLyTofpDiPf/L1ZbdyqJi+0rQkNfet9Pu1UAr5f32K8scSosje8mwym/vtXGx350yVQQfduiqVhGU5siuvZL2IJLIVDalod0y7ifMtXtDsIVnq1/k0zsHvlKX0ElX31ybJU6rld8oHOGocpxPvunR06hz+LqTX+gUrLegCXLs3lnhZoogng4cDYquANxEswXzp+Q1W/CnFIcH41Xvv8GOzLJKWeQFGhlyDPA1f0UTrnHUhz6H7dsmERHllXR8sJkebAgUu/NH1ebdO4qEV357sts3qu5Sg6uKuXRLfDlQZ1NmeafJil9eGnt2Fu2jkINOR1e0x8SRjqIJv96yh8AQ6MM1vh26XJXT9dH2O1PvDBX5pUJnV9PZiU6SCN/kJs+RIv7djI8C/zY29rZr5c6SE5tX+MCtnx98AeXCA5Iuhj8AaZCOqKkmzLMHv7bR5sjNc/gBpPho/SDMEA+q0TxKAi2mL0MHvOiYwnseTCVJbcSJkj577Xi6Mkp4cos6FXx5jeVk1G3bpmMZ2WTSSaEoj9jRQgfYpgEDB+0JIldPIcui/v1Yw0/KSbiaXOCDQOfWquvt6PXRZNjDGXItnfDprKzpnu8WajtQK0453lYMjl3sc+4svj9lSSfKL2K1VG+M2xxUw6QtQaY08uZ7u0YY0KUJhJ9e4+m+67ZyghdJXgNa1u4tnf7Jvjka4eiWnPb+AyfWH6CXJt7q5rnCUBZl/PhvV1I5VOmDi2ieuD6PRzgag9CQhzTjvNiNrGDQ/i6AAR2uppBpezLMbxXgKYohWmcw9sSFVLNoh2Nb8A2sVMfCi/CSWOXu+2AGK3cWfx6ltIogBX22w9NSHG6xsvPTAEZ
 Eq1xqrbW
 KvXvrVC3jnYUTAqqFMtfozeawl0/ZcnlYzBbF8GI0SDYeC+rioj0WLHX0x0fQR7NL4qFWvQLLAMcDqkjd4itpk677S6fhWIvc1KW5p2NROyunXbembCpTu+6gTywo0TzIK0+Dfqydw36NR7cpvtz/zpK8D9gBWlpGgu7fFcHTTx2cQGtI7+NrIvf5bHEBh+VN9+9udnAQca8+6ZF2KplaU6qeuZMqSx1ZZuX12n3NOXAulOmmZdMDSDvqLl4nR/qBE49fyXKfROZnAkGOH7YWZooqjYfkkIYiGi4c1n2dO1rsXi1DxvS+tRG/sElmtrHLv2uP653a6iOPiT7uJTxsCE5W059eyjnxcNa8akt1ownKOoSJL2zTXcD+fWifqWmcsygzzVik8JddjRM6xju+LjQsHNnktbUdafMUbYKZ53vmaUPhuAZY4czSaBH8wNkF0qGiG4MdXgIvRonpK1M8aKsO3WNW4slTRRWzdoBn1T0ohJZige6tMiTJSkiLDW4DyUTHaAedmQ5reIwY6iY46jS51Ic/uBEO0r6VzPZblIPi+dkDDTQcoC1Gj9A3J2TCIVTKikq++d7OlPA0PI4l/3Ysd6gZp7bL1Lg2sHb31mzn5WRJ4JrVrZPN6stmwRI2rzySiwlVSv4TdVKMn1JwkHKhA4ZNuFOZzpZCNcD/2RfAp4Yko0r0usDoHLEQ1RSztwfq
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mike,

Mike Rapoport writes:
>Nit: in this patch the struct name reads a bit off :)
>And even after the next patch actually adds stats, it's still somewhat
>misleading because it mixes state and stats.

Fair point :-) I'll rename it to struct luo_incoming in v4, so the users
become luo_incoming.state, luo_incoming.files.failed and so on.

Happy holidays!

Chris

