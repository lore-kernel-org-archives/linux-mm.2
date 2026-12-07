Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 67D9E606A339
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 19:43:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FODH4aLo
Received: by kanga.kvack.org (Postfix)
	id 1F1396B05B5; Mon,  7 Dec 2026 14:43:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C8CA6B05B7; Mon,  7 Dec 2026 14:43:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0DE906B05B8; Mon,  7 Dec 2026 14:43:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id D686A6B05B5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:43:21 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 528C1A0A79
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:43:21 +0000 (UTC)
X-FDA: 85518211002.25.B48BFE7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id 95723120011
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:43:19 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FODH4aLo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796672599;
	b=lAMt3TG8bQJJwzhzQOM57dVU+fNCm6kjKlD9rVaLykqNUy0Kw3cwkD5wNiIojPGVRsiPym
	Wh/mHS19FwIB8+/CDkRh4Z7MUd8hzmJ4Mq46NtVRJok74WslTt9TRjAeT0ctkDIQoMGIdV
	0Er+7q0dtLHhVUjHig0BddcAM6I1leQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796672599;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zOH/maiS2Star94IBoXdBKuqA4zz2MOG8pxkR8NDVm0=;
	b=pXXKH5RoNkxx29uFbHfiQyLkYrzdXqBK0VptIYuOZwB0HuXeqLHOqgrpkAlale2zJ3wh9y
	5PUs475mB5jhbMOL4NlCvuf+Sssi0X+LT6fOMZhE3I2otqNukNEeoIe2u+mSqT2CvFLzmN
	e+3h/EzYFl1QBG4QLxYNu2sSiutshSM=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FODH4aLo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 26B5F62354;
	Mon,  7 Dec 2026 19:43:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C3161F00936;
	Mon,  7 Dec 2026 19:43:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672598;
	bh=zOH/maiS2Star94IBoXdBKuqA4zz2MOG8pxkR8NDVm0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=FODH4aLoKLbgSPohzU3ytTfxL0hzVXWkzPFrFJCfbG47bhoKlIXOCf1wsA9KZVCOC
	 yUYQuLCVFoddQP6qNGr1khMlSv7/ZEv3DCuCJW61xbS23e4MhWNci+DZKN3FoxcoT7
	 vV+4w9ykBS/BGQ01KG2qAPNr9jWz1FQgM3BScGamGmJ2S7vKpT9FjUK1bmd8AAddVA
	 kcfDsGLRZVXQLc0ZhpFt7Wm8WdPOeqdiCkGu/gAp1JitUzssVmjcfN3b6AS+wI9hW9
	 7w0Nm+eRKzfGpP7enYBJc4d3gde1HRBPcT3uIjpFMqw6ZrnMYRqrSyT68s8tbNfOxO
	 OpKYU3LOlHLfA==
Message-ID: <f4d233ac-1cf9-4b01-80ac-50e114b4c6e2@kernel.org>
Date: Mon, 7 Dec 2026 20:43:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/filemap: bring a folio uptodate if all blocks below
 EOF are uptodate
To: Carol Soto <csoto@nvidia.com>, mm-ci-bot@kernel.org
Cc: akpm@linux-foundation.org, rppt@kernel.org, vbabka@kernel.org,
 linux-mm@kvack.org
References: <20261201212140.1168851-1-csoto@nvidia.com>
 <50634d50b710df921eb20fdecd62abff3ad086f2f66d3ff5b1b59e783186fb2e@mail.kernel.org>
 <b3551e8b-85d6-4595-a52a-e2077d7fa364@nvidia.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <b3551e8b-85d6-4595-a52a-e2077d7fa364@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: t8bgriqcziis7ybgifngub3ank388uqx
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 95723120011
X-HE-Tag: 1796672599-208800
X-HE-Meta: U2FsdGVkX18GTHrY4sMf/JGXzCz/4bFooGmI8RFx1UJlWV3PgEsWWVX9iZnFoHNuK4EChALk60a+iubhs52NumdnlnR29vP0EBYkZhfzy4U4fpcCE99IPo47bbKD5AI85T1/mQZNIU2B5wluoB1A7U5Urb8CXCvJhDE1F3DS651pYkSIvaMIDaPl/qEtkD9aXc2pYUbNFv4IgUTkpSx8TqTD62FsNRHnoJdpKYHiomNPrju1Dl5m9255Q9JnNspAb6Eo482A5lbBFn2/hYJehaXEEcw54TNS/UEvvGEaqe6uhGJtr0BcT6jDkorU7Hltd6MB5XW0NMfP+H6DGySgFMcDVjuGXhfeu6mvayerllyUwwg1zO5jmwdjPkwfSfurLhMzecnGxStKw21z0nUhwe0+EpbQvSQ/DqmVGs79umxaLJ8bxOgiZR0DkBGpZ7NHm9kbOulvcYkjyXHktfdmUIKbXwPBNjFIfy1MmfG+S3NktqIObMb7sw4AmqAE3cmVJyh6g3Rw7z0NrVRSuXLo35mlQkhBCzWG51d9z5XtJMjWSGsZ9+QhEwECgPbWwi/86qXdN676/DX0fva4vU5/VpEDPte9tRGTlDianZl1amYqoAF9pxFmOg4/xHINGmnDwbW92a+nWmnFn3vhTdw0xMtvBt3Bcruhg/cOviMHul3MPDYrqRZg9usNHheR885DNu+S8q4t1SGOnY4NcMpoEV/5ilqtM2GpmcABNMkIMwaWZ/FIKm3CSLiDjN0UMnehOtHt9XuloNoXUDepAG7FkzN3ZnjumYpMpGqYK1RQfeYNEjsiJ3Cw8pNEEmVW1IQLyw3AQqGkWuvU+dDnsz6eU57tKcotK4BYEa78CtXoDPz6Ht9bdVSOImMmyoR9oOX4u9j8SraLsxxQkBe1+1oE9FjLVHFTGg65GTNc1QGkQzplhX97zxtSidAta6gc7tI1eiNyHKGTXeFp3aFwkXW
 hFduyGAD
 yWqbviTliqXZC3UqAzqwRitCnIOkiJX8VgIEzWfmmbKkja5VxvoOJv+nZaLu+BaYX7IdksSs0CCKTN/MrsqV6CtA8dO3V9nAak85PiKEcC/I31pmueNL4dWQoMKWnR1WC43I7hb9OgpUE422smnuOuG1jK0nvKiXzFjUWog6SonbfhV+wFl8EjRUfHCsZPr3pHgPjKWOca6QES7WeH9s9OVO9uvFs7aghiR6mpWOY0TJEuKlv/L+a4taiP7pop+YfcRQzX2eIRvLJMUcsVXr1fwTh5K/yZC6fMdcGwVp/KbBlIBFIHwMjQA/qFAGUtfjfrmpgSzvW8EchtM7T+Bhqos/lkARRhnIppT53mVYBNSN3ThCBwer2jkzwm70KfgExdYxtTNS4UTt69jrPJ7XjgMevZfBpHnkX7xS2JDBrCQyxeBmatU3Gvzn2LjK03AddvSxYlyo8/F+ORWhFyRyxUOr05lFJHntDh3iJ/ysqSyKQe4eIUCPw9+CnEYroIfGff28sNTsCSwXahaplqf5meqgy41AU27YgqWqX3lNfOTIA7/kgjZshiG+leuNMN6qXkVRTK8iqaQQW5TezAOhgd/co0CV0jiJIqwsx7b9rSwotQFk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 18:59, Carol Soto wrote:
> 
> On 12/4/26 9:06 AM, mm-ci-bot@kernel.org wrote:
>> Dear patch submitter,
>>
>> CI has tested the following submission:
>> Status:     FAILURE
>> Name:       [v2] mm/filemap: bring a folio uptodate if all blocks below EOF are uptodate
>> Patchwork:  https://patchwork.kernel.org/series/1228646/
>> Matrix:     https://github.com/linux-mm/linux-mm/actions/runs/47349578774
>>
>> To check out the tested tree, run:
>> git fetch https://github.com/linux-mm/linux-mm.git fa7142277f7c0d4ab4d02b5c98ff4430463e0b87
>> git checkout FETCH_HEAD
>>
>> Failed jobs:
>> VM tests: https://github.com/linux-mm/linux-mm/actions/runs/47349578774/job/145098144827
>>
>> Failure log for VM tests:
>> Step 'bash .github/scripts/build-kernel.sh' failed:
>> Building kernel with MM selftests configuration...
>> mm/shmem.c: In function ‘shmem_swapin_folio’:
>> mm/shmem.c:2583:21: error: implicit declaration of function ‘swap_entry_synchronous’ [-Wimplicit-function-declaration]
>>   2583 |                 if (swap_entry_synchronous(si, swap)) {
>>        |                     ^~~~~~~~~~~~~~~~~~~~~~
>> make[3]: *** [scripts/Makefile.build:290: mm/shmem.o] Error 1
>> make[3]: *** Waiting for unfinished jobs....
>> make[2]: *** [scripts/Makefile.build:572: mm] Error 2
>> make[2]: *** Waiting for unfinished jobs....
>> make[1]: *** [/home/runner/actions-runner/_work/linux-mm/linux-mm/Makefile:2244: .] Error 2
>> make: *** [Makefile:248: __sub-make] Error 2
>> ✗ Kernel build failed
>>
>>
>> Please note: this email is coming from an unmonitored mailbox. If you have
>> questions or feedback, please reach out to the Linux MM community at
>> linux-mm@kvack.org.
> 
> The build failure appears unrelated to this patch. The tested commit changes only mm/filemap.c; mm/shmem.c, including the failing swap_entry_synchronous() call, is unchanged from its parent.

yes, temporary glitch, please ignore.

-- 
Cheers,

David

