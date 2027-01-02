Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 80449606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 00:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROVZrA3y
Received: by kanga.kvack.org (Postfix)
	id 4BA826B00EF; Fri,  1 Jan 2027 19:37:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 443F66B05B1; Fri,  1 Jan 2027 19:37:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2E7B96B05B2; Fri,  1 Jan 2027 19:37:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 033596B00EF
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 19:37:48 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 505A4120426
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 00:37:48 +0000 (UTC)
X-FDA: 85609673016.17.6FF4BAA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id A917420007
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 00:37:46 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ROVZrA3y;
	spf=pass (imf03.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798850266;
	b=RI8Pjo2sEDXuIPkGkd9C34+/8IXyoV929A0O0+ALHv9YRVATbaoSH/BeaqmDdQbTvXuEeZ
	7C+9lL+drLqsFcGzIqq/m92mM75BWdRgcuPcaj6m8ELDCfS9fcQLpvsYhHeLVVJk1TNEH/
	dxVdqnFoluzs+5cuLEVM4vN6+RTQ8YQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798850266;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OZvM9kFO/xZoMagpoiA6ZneHHhmfpIZ3jE6FI65epug=;
	b=hxOupwk+UEJ+2UdJ23jet82UtE7WNh+vCCA8lHO+mXrV74b1Ar2W1RvvVjgmb8TawY3WVq
	d4SNE1CizGjfx4phMbQVwZ3A65H0CLOGPivqmanGOShAPul6jNY3LFnjVLY7m6o7kgSjxR
	8uADGvxafyEvDvBzlXFbS/XEwy9AEI0=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ROVZrA3y;
	spf=pass (imf03.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 075D942353;
	Sat,  2 Jan 2027 00:37:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2AD31F000C4;
	Sat,  2 Jan 2027 00:37:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798850264;
	bh=OZvM9kFO/xZoMagpoiA6ZneHHhmfpIZ3jE6FI65epug=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ROVZrA3y3L6VSFc50jSt/f1NwXrWMlF421vPN3L6U55o/MFhZnsSZaaRPlrCFSUJA
	 Pk4VStlOUTBNKZr11diZsHC1+zDurYihtLj9ksKO5HifEjlOqfxH6rBB8Db+HpIIvH
	 Ei87Dlm8MtwYnMxaC4aQp0RoIA16zd3PA5J3i4aHm/xqrbTuFrUhmHuXd/fg/kFZAL
	 wesE7/nYyjNN7+J3/S2EtSZ2r6rlwq99HAJfMyVB5Wz3lUUkSzYZ06X+4OlrVFY00E
	 W11lyAZab0lS5T9G6Hn6nxVhqJ+Ve8p4NRiu9V2xtd5Uj1uVFccclYeMNAgZuN4rNL
	 38N48pFSWUxFQ==
From: SJ Park <sj@kernel.org>
To: Aveline Noir <aveline.noir@linux.dev>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH] mm/damon/ops-common: score pgidle_set hits as cold
Date: Fri,  1 Jan 2027 16:37:27 -0800
Message-ID: <20270102003727.61689-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20270102-mm-damon-pgidle-set-score-v1-1-f4fdd2ef3bf3@linux.dev>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: j6sw8hfimocnw7idg56uhhpzhgtbuhqg
X-Rspam-User:
X-Spam-Status: No, score=-9.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A917420007
X-Rspamd-Server: rspam01
X-HE-Tag: 1798850266-640274
X-HE-Meta: U2FsdGVkX1/PqQ/Pl3z6n55lmSqU2xx5pBVBOKJF415jHygzqReWZ/JiW0TjpXSJCBiykP3pl+0bmwGOagg0Wr7w4qAyRrXkLyIarjqolwOUxbaS7evcqnWbM+sFNo28/5Ak2jelyDjmVdFVVU4B7z48w3V1PFZEdvivxlg48kjoKz8KDxmyPyUgCCrqBIRtNvZahKoqcTovBLXruIlaD69RPRWlYRP1bl4OCLSrbUI+D7vv4zlMaLvXb1Y90+rIrvrUWIUrl6ni0qdT4tj4YBpzMlbQKjm2BAbO5WyqH528SOHRt0qgmA2be0e33pHYge03R2vr/uIRS4pWvpf+ADKYF/e4r78i6Fh4Y6QutWHgkpY99Yj6mxF8y0IIGKFos69iVZyqgL0dbfeFg7OtL4Ey4oIiy79GzycMrVmp7wYValYDrDOMVZHBGKT4Nuz4tZ3qwPimo3E+dNQeP4g8srwyasi2sQCrLzZZ6Xg4l+P4BTE5b5zJy1AC3WKNiEYnhKJlcbq+4e1Gky7Et7PuxVaPSZNLGsDiKy1XB80GDVdmHZkdggCy0Ne3OXXkxS4llMa9DjGV2ZM14dVO+De36wNiWyA45QNbvnCFLkf6rIvrBSx/LwFjh9Vn1IWvar50kxIdG0AdKybEkIPJS77bjdULcEjAU/j3NHwL6Zhogan2viKDAiQhdSAeES46la3Tw1el3hnyO5QCSaj5Tb6C83UjELr1KagP3NNxfESZtEIN8/SQVnItnVU+8ccBo0KFrXulN7//YgitODMZfiFUq53tLuSQqX8l94CmwDs1Bug9afliaT/sj3gvIF4u57FaiLTnpwuuu4po1z5B6sdUyYpXrXX+0vqBG6jP1NYofs1uHyu6fbLlGqowP+W4ASVfQFE3M1Zy1jF73juAs18FTZuO4N3vN9t+dKQPN3R/hRclnXPX63//E4D9EvTfoZVSDDi03hBjz1AWvUg5pS6
 t+LLY/r5
 /HoyhNoFzgv56jFXdpc1Tiq5O+KiquQs8tFscZQrV7KSmS+cbRVUkbdjiQObs8ogM1A8Dwp14BQFROsXBlkjVJAyMyZBekyvSF/jAt60JA39DA8S5Rm2cW1IfdDwaXW0jfcsrxzpQeaIXW2Qtfx+Ik6IIzvPmxK/YQK43MDE4D8SDwOXaH7zAxzumxvyw6M/fL5+hDQ2vlZVUpeRF6WeNMKjgMBbmTFHeJiOATVdAsJrATqmGvO9sQzSJf3iiyBVR8JeAMVmX6kWatbSfhgqtI6RW0rz9m18oSdlzq5/TV0tQDGMe9BQ6KXRCrmU9owHkxTWhRN/QL4E7jCV7b/CgFbk7T+14GGtp1Sozdg//VigHLitjcsIvu12U4saFLUTeLfjL55wCFVvyqucyuS8H1ruhOUYsQh41LJBj6hYYZsxLStSxmQmTyCpoPccYwiAue5p5NjxUySqz0zwimRkPifS8bZNJPS7v+OVd7z5JqFlt+TCNUgde+wVUzpYo1UeXJkVpVHpJP0dk51mkl/R0X7jIpZSF+n3pTTA76sVjEEttkERNL1AupUfJaw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Aveline,


On Sat, 02 Jan 2027 06:26:45 +1100 Aveline Noir <aveline.noir@linux.dev> wrote:

> DAMOS quota prioritization is inverted when a weighted pgidle_set probe
> is used. In the worst case, pageout and migrate_cold reclaim or demote
> memory in use while leaving idle memory in place, slowing down running
> workloads.
> 
> This is because damon_freq_subscore() counts probe hits as accesses, but
> a pgidle_set hit means that the memory was idle. Count the samples that
> did not hit for such probes instead.
> 
> Free memory never hits the probe, so migrate_hot can now spend its quota
> on it.

Thank you for this patch.  I will review this after the holiday season [1],
since this doesn't look like urgent.  Let me know if this is urgent.

Otherwise, happy holidays.  Looking forward to your continued Linux kernel
contributions in the next year. :)

[1] https://lore.kernel.org/20261223072347.65676-1-sj@kernel.org


Thanks,
SJ

[...]

