Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4217B606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 06:48:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=f/gz+v5/
Received: by kanga.kvack.org (Postfix)
	id 135216B05B1; Tue,  8 Dec 2026 01:48:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0E6166B05B2; Tue,  8 Dec 2026 01:48:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F3D316B05B7; Tue,  8 Dec 2026 01:48:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id D22126B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:48:54 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id CE6F3A060E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:48:53 +0000 (UTC)
X-FDA: 85519888146.06.B8CC445
Received: from outgoing2021.csail.mit.edu (outgoing2021.csail.mit.edu [128.30.2.78])
	by imf30.hostedemail.com (Postfix) with ESMTP id 0599180007
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:48:51 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=outgoing.csail.mit.edu header.s=test20231205 header.b="f/gz+v5/";
	spf=pass (imf30.hostedemail.com: domain of srivatsa@csail.mit.edu designates 128.30.2.78 as permitted sender) smtp.mailfrom=srivatsa@csail.mit.edu;
	dmarc=pass (policy=none) header.from=mit.edu
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796712532;
	b=0mQ9UL2bjqLQ1XPKZcu28DCM7x54CIGli/7A/F5Hbi7bM7oOpwGbPrtyeibJc8rfCm7tVi
	GAcZX+dGPE/ub1yNjcHCQp5DNV4CuG0CDZeW/rV09le+WWlolp5rMW8ZtH+GHNWBYsuf7G
	6TxOSsjnSWb+DcBbNP3oC553096NQUg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796712532;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5Btej75a9/ZhCDxZKoKNslA2hK9B+HpDpylAywaHhzk=;
	b=xAfidEF2hus+1+enxyFahBWbFfp+sY7juQyd4KfXv66DoM9njTKH+v4pnHRYCC6TQBc0Fx
	6ylP7/c5l11GmLLbVTwiYzMsQuTXwCpT3O8+UP3EvAdb9EwZGYRAjzUZL/pcCaaPVKl+MI
	nr/+rkfPufHiYs0I/lyQ1Jd2xu0y5Oc=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=outgoing.csail.mit.edu header.s=test20231205 header.b="f/gz+v5/";
	spf=pass (imf30.hostedemail.com: domain of srivatsa@csail.mit.edu designates 128.30.2.78 as permitted sender) smtp.mailfrom=srivatsa@csail.mit.edu;
	dmarc=pass (policy=none) header.from=mit.edu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=5Btej75a9/ZhCDxZKoKNslA2hK9B+HpDpylAywaHhzk=; t=1796712531; x=1797576531; 
	b=f/gz+v5/DmqI4w5BHe6i5Q0CapEjMMf8OtRAwt9dZYt4OYLg1AwWbzoM/hUxRTfDfZIg9dpPhDZ
	dX/76JQckz8sJfkLVOBsqdMbFpA7szEDannizfmsv6yqnC6B8g8+IZqRtNnRpTtRe9LGt61/OKc/R
	8Y59BRGtPcu9dfl053luJak/Od8DCNgmbSiOF3CGUheCa3UmJC/dBYLTSPeZLRg/HLEJkbZkywNUI
	5zaqjdtNqCuKVxw0jexn0ywociokDgREoZ2JqiHqgRa0FCCUyMJ5/mmJy2qUqozAtldRx/u6ZSrAy
	C+Qlw/9Xlg1Po8M3JH6Fzebn37CdbiDYpx5w==;
Received: from [167.220.238.219] (helo=csail.mit.edu)
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xap0I-005cUR-Dt;
	Tue, 08 Dec 2026 01:48:46 -0500
Date: Tue, 8 Dec 2026 12:18:30 +0530
From: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
To: Saurabh Sengar <ssengar@linux.microsoft.com>
Cc: dennis@kernel.org, tj@kernel.org, cl@gentwo.org,
	akpm@linux-foundation.org, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, ssengar@microsoft.com,
	srivatsabhat@microsoft.com, jork.loeser@microsoft.com,
	tglx@kernel.org, ptsm@linux.microsoft.com
Subject: Re: [PATCH] percpu_counter: Compute the batch value only once at boot
Message-ID: <axeoPj_AgWMY0FHc@csail.mit.edu>
References: <20261207191309.625624-1-ssengar@linux.microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207191309.625624-1-ssengar@linux.microsoft.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 0599180007
X-Rspamd-Server: rspam03
X-Stat-Signature: wmh7mgiykmhfgufysycan1ftksddai43
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796712531-9961
X-HE-Meta: U2FsdGVkX1+CAlGSIQHsj81bOCAFgkT6bpNNyfC9xl78aixQd/APZdW91Cca1smTDFFFESZk6dO7q+wQWSfg1wrZgtz59BCcPRZPLrn9U9AX2cxrz6Ht5MgmDHeRJO9JOq44T7xaXnd0FkyGXtD6AaWBK4snrZuM6VUsKVVZeoCHFFuhU8PT61vxCS4QLuMlswygfnikHvP40XlWygePdRIPY2fTXB0F9Rbo9VCdryvPlXkc4w8p8NRGeDl8WOHYSM/M1mYRIzZwiHPpzFQM9zfrFtwh16HLkst07xLThv1oziNFnAIZVX5M+7mZ8ZH0aH+Ax9nY1GIFzj9biLCqrn981mT2KHkTP+40sN2ZwGwOTjaH36KOtIhHd2BeaEagIdSsyJoAkPo/eluPUWNzSeD1ksavPLjmbCHQipuwn8dCVoSRv02/nH1wW90sJlY5gO3CC0npqHiJV72vNKqbpJ/VwhYDnV+8FVhUOsrAyuiZoFnRjzvBKpd8F0yUtnYdHnLcSbgpQF+0nXiK6mn2F8tbz4xOXqpVTxmd3Wry9s5v7kSRrer+261dsyHwpbRpQgfLS94HXMPfW60C3SNAMiJh7lVCxhqbUxQzsubCibMQ6KpMxBJzns6KoTdo12fwT5ml0vSmN0CPz01CIPHafYfmwZH2EWd5rKjU7t7tP3GdbhJqauN2UiFGTbXGxFCmrZmTxnH2SpxKgrd3VdekpnBsNFXpNCSFg9C1XiJxqaxtFr7/g0sCiyjx0EaAWZDSALPuglOYpZa7Iw4hcwmS42wy0PzuB5ARmtQBQYl96y4djI3kcZ+smAB//r+XGd0f1KI4PGBFwyEnEwx52bjvjkd4Kh4y0xPjoiqzcn8U6+KcehRHz9U5L8N/lvJE/pGyfozgDIC4ZscJxExSrEliAjJyUIoqmV0AU5nNGgGhRX/6b0pAaSKjO+L+nYy5DoF9/KKGxY8+x8IKyShvyjH
 ekY1odXa
 /eq5pXT+EE7jezPnfnPa8HSKqCvVTVSMnI9Zs0k7PLQRaSYg28AIi2ZwnMhKV9otf/+0XFJk8Qg8XQfmiv3+PDi0sb8CqI+Cs+mYAEQp/obPWs0SYN84UyOVRb+FNXtbtzHFlRHtBP/no+uiB/Zu4B3NEr9UWXH+P181uJ7ihwi8IHr1225MYY3C4kKPgeLNZfqhIWlBOxQtOLn8YySKYnrUD1EdnJ+8xSKZG7j6ZlXqpoi9Is1ExiIL3InePrHLPbHTqejc8+QLbxHf1X/+huAb0Z/yA2bbplpQHwrhKgO1nuv6oEV9t1Af4vDiLKFGLLa0liWhtcingv1l4Nj98RRS0Vtbdcg1fpLggokTMWDmMlQPtZBPmB6oxZmyXeI8cq6uKdtPhAwzltdhDgh7q5a0+TzSrYfhl8wLpF5bdVrIrrFOnqAxNulhP0sHEs2xokB5D8ElxssBnOXUEvwYcSXaHEP+noxZn+kdThain5xfBIIA8Z+q0GjFUrp922NeFHk9y7oRQQ6SoDG7SSx9ylRWouQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Saurabh,

On Mon, Dec 07, 2026 at 11:13:09AM -0800, Saurabh Sengar wrote:
> percpu_counter_startup() sets up a hotplug state whose startup callback
> recomputes percpu_counter_batch from the number of online CPUs. Setting
> up the state runs the callback in the hotplug thread of each online CPU
> in turn. Every run stores the same value, but going through all the
> CPUs one after the other takes about 40 ms in a VM with 640 vCPUs.
> 
> The callback doesn't depend on the CPU it's invoked for, so compute the
> batch value once and set up the state without invoking the callback.
> Hold the CPU hotplug lock across both, so that no CPU can come online
> in between without the batch value being updated.
> 

That's a good find!

The code changes look good to me, but I'm a bit surprised about the residual
time taken.

> In the same VM, percpu_counter_startup() then takes less than 1 ms.
> 

Even after the optimization that makes it run the compute_batch_value() callback
only once, if it still takes ~1 ms, that seems like a lot, isn't it?

percpu_counter_startup() isn't doing a lot of computation, and I'm guessing that
the locks that it needs will mostly be uncontended during this stage in the
boot-up, so I'm a bit puzzled about what is still taking time.

Just to confirm, the actual callback compute_batch_value() which does:

        int nr = num_online_cpus();

        percpu_counter_batch = max(32, nr*2);
        return 0;

should now be taking only a few micro-seconds (us), right?

> Signed-off-by: Saurabh Sengar <ssengar@linux.microsoft.com>
> ---
>  lib/percpu_counter.c | 12 ++++++++++--
>  1 file changed, 10 insertions(+), 2 deletions(-)
> 
> diff --git a/lib/percpu_counter.c b/lib/percpu_counter.c
> index 87b261b87b0b..1b02ecf336c9 100644
> --- a/lib/percpu_counter.c
> +++ b/lib/percpu_counter.c
> @@ -401,8 +401,16 @@ static int __init percpu_counter_startup(void)
>  {
>  	int ret;
>  
> -	ret = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "lib/percpu_cnt:online",
> -				compute_batch_value, NULL);
> +	/*
> +	 * compute_batch_value() doesn't depend on the CPU it's invoked for,
> +	 * so call it once instead of on each online CPU.
> +	 */
> +	cpus_read_lock();
> +	compute_batch_value(0);
> +	ret = cpuhp_setup_state_nocalls_cpuslocked(CPUHP_AP_ONLINE_DYN,
> +						   "lib/percpu_cnt:online",
> +						   compute_batch_value, NULL);
> +	cpus_read_unlock();
>  	WARN_ON(ret < 0);
>  	ret = cpuhp_setup_state_nocalls(CPUHP_PERCPU_CNT_DEAD,
>  					"lib/percpu_cnt:dead", NULL,
> 
> base-commit: fd971297c11afb472a377ace9708fb8d84dc11b9
> -- 
> 2.43.0
> 

Regards,
Srivatsa

