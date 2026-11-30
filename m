Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 81E0E606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:45:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=RDThhsDd
Received: by kanga.kvack.org (Postfix)
	id 8922B6B05BE; Mon, 30 Nov 2026 12:45:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 86A946B05BF; Mon, 30 Nov 2026 12:45:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 780986B05C1; Mon, 30 Nov 2026 12:45:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 563BF6B05BE
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:45:07 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E6D49A896C
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:45:06 +0000 (UTC)
X-FDA: 85492511412.23.794A688
Received: from relay.hostedemail.com (unirelay07 [10.200.18.70])
	by imf12.hostedemail.com (Postfix) with ESMTP id 0DD3440011
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:45:04 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796060705;
	b=DvjutnJE0CsXkmCfZlp1S6pacJzwqXZ3ZkRQzJdbGVMpb0pfscjCJBKzUcR1ktnvmO4tp7
	8i/p2KKfZmol1RI/JnpBvxJWbQ53MdaAzwagXpZZL5HAbojoCkqX9UjZuNfe5cqL7zKCpC
	7yRKIL4nnFw3G0nblh8PR9pc3FhvW40=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796060705;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EhevmirBERAw7KsfNHUFOCu8CzAjD+giDaMMHWb8eJ4=;
	b=hMTJHALjeOEfCAPJIzIps0dEgoWiXEQ2/YJmoDXeSSywzEfsKQpZMR2EYAfG5jEBcC9swN
	K8c9oT2ZiUpQwaHiIA8RtwNe1PAR4kW/infw/0lbtlsfzSwjXiHzEg3xI7RRhBokjaxm1G
	B4DdmWu6sO+oqsSPWYLpdq4TCKO2vxo=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	none
Received: from omf16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id F380D160B8A;
	Mon, 30 Nov 2026 17:44:59 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf16.hostedemail.com (Postfix) with ESMTPA id 2AEFC2000F;
	Mon, 30 Nov 2026 17:44:48 +0000 (UTC)
Date: Mon, 30 Nov 2026 12:44:46 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Dave Hansen <dave.hansen@intel.com>
Cc: Valentin Schneider <vschneid@redhat.com>, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, x86@kernel.org, Thomas Gleixner <tglx@linutronix.de>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
 <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, Andy
 Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Arnaldo Carvalho de Melo <acme@kernel.org>, Josh Poimboeuf
 <jpoimboe@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, Arnd Bergmann
 <arnd@arndb.de>, Frederic Weisbecker <frederic@kernel.org>, "Paul E.
 McKenney" <paulmck@kernel.org>, Jason Baron <jbaron@akamai.com>, Ard
 Biesheuvel <ardb@kernel.org>, Sami Tolvanen <samitolvanen@google.com>,
 "David S. Miller" <davem@davemloft.net>, Neeraj Upadhyay
 <neeraj.upadhyay@kernel.org>, Joel Fernandes <joelagnelf@nvidia.com>, Josh
 Triplett <josh@joshtriplett.org>, Boqun Feng <boqun.feng@gmail.com>,
 Uladzislau Rezki <urezki@gmail.com>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Mel Gorman <mgorman@suse.de>, Andrew
 Morton <akpm@linux-foundation.org>, Masahiro Yamada <masahiroy@kernel.org>,
 Han Shen <shenhan@google.com>, Rik van Riel <riel@surriel.com>, Jann Horn
 <jannh@google.com>, Dan Carpenter <dan.carpenter@linaro.org>, Oleg Nesterov
 <oleg@redhat.com>, Juri Lelli <juri.lelli@redhat.com>, Clark Williams
 <williams@redhat.com>, Tomas Glozar <tglozar@redhat.com>, Yair Podemsky
 <ypodemsk@redhat.com>, Marcelo Tosatti <mtosatti@redhat.com>, Daniel Wagner
 <dwagner@suse.de>, Petr Tesarik <ptesarik@suse.com>, Shrikanth Hegde
 <sshegde@linux.ibm.com>, Dan Beimborn <Dan.Beimborn@qube-rt.com>, Pak Hung
 Vincent Chiu <pak-hung.chiu@qube-rt.com>
Subject: Re: [PATCH v10 00/10] x86: Quiesce text_poke() IPIs
Message-ID: <20261130124446.72136a89@gandalf.local.home>
In-Reply-To: <bd44c11f-6f2f-4b72-ad3f-a8a9af23c4c2@intel.com>
References: <20261127201221.434876-1-vschneid@redhat.com>
	<bd44c11f-6f2f-4b72-ad3f-a8a9af23c4c2@intel.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/MQwgt+HGu83HOqUabO4h9qL9JzH7m7aw=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=EhevmirBERAw7KsfNHUFOCu8CzAjD+giDaMMHWb8eJ4=; b=RDThhsDdfC3q/P/Dc/XukxkQZgM/TXP0MQYaPQ/KmzHArPpO9KXLHKZ/fBVFH+1tbRuT+xyII3JvUrCNWiiYbVg0yWCS4MeTPv2S6ShtqHIVi3YUJVPbyvqyQ+vP2dRQPB515/x09AA4cefFOV/sKCLSLq0WxuxebAfrf1gNDfw=
X-HE-Meta: U2FsdGVkX1/5LRc6e2cNqiTpED1ZQCnHf65bHi9RbnJfaKHgqR3ZrFvLsNZgphiPSGk5vS+JbQrgMAWnxhMkBcBVDcSQooXK1voFjjXSjB2uHCbh5Ee8ijhnmVL8J94ix5aP7ODi2egk7UqssHl39mzVsIe0IF6Q3S2PqDu3AYp/wYbtyJWGMVh/cURiUJnbo4JUsvDPrwOvrbmJS1XlzH8Utswgf4khxd0h0zQBdTrCkg/glOPqVjWsouM1j3Y7+1pWCFGSaP0t7b79iy61cKvd65AnMrxVbgq9B0RYlA0IcKhTfY4PeaoI15fXEemQxI0xEtxeM1wnFQ5/relPqrBgHTRwA30A
X-HE-Tag-Orig: 1796060688-604276
X-Rspam-User:
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 0DD3440011
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_2 autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: udbosmxdee84w1yqwcfxemhugdegnos3
X-HE-Tag: 1796060704-369207
X-HE-Meta: U2FsdGVkX1/rEV26cEyNf5A8kSj1gXtt9a//4RCE0F2oe2einZBJ81+KBz7zObGEqwyVsnU3agyc7b33u1mb9OPzF3u8twe6uGtjJdDrC8kLQBWFikD8R0Vg82CWW6o3b7uxq2+mLwRsNp/o87XXubEASHWBJubP0BdGwVTjF1WJkd7u+Y0371Mrk7ZqF47R+GleEfcynK2WcR9UOUNbY5agxH0fwg8eUmaEKYX9ziImcFI80kJ5iD/GKcNz2vDAM0LfFcnpQWkfEnEpdI7eShlY9hEUMFcAfFYJH2GiTG3uJDROkLrLLyfjeMhO2y68+acEVKT5QofdanQBMsXI0O7dR2xwpZL8ND2cV3sC2zqUD7oRc7YsCDorXl/GidBO+Q3fbxajyT2D4MjDm3GBGC6NDooESf3M+LT8z0J41iMhv+dxCiiibNh0xlQX3KY6FPZTb/kGLA2GyDBiFPTkwZJD9tSLmj9VNDj/epy4Dc5TtLkaEnEPaIoHhLfad0a44WxkEz+GEAYw/6AAT07r2Ok5zXHCV+zouxQMyZfIUDiBcHA6aqMPaDsZh1jQD6J8CSJw2M0a3/uQ9OmbhnY2okBbDloJYODo3YgPncGMmE1qv4sUw0+wmB+XWZV6bFICoSspF+MJ92YqshuokBXRt3veaVt+GB1XY2XSzZZoT/4ilXty468SQLzZqBt40Lt54bUDlVAgiYCgO3KUuk+H9oVvlZLbBImfw4H9IkjWBUbT3y31wQz8yCLysmVZq7SdzRf2V7jJ9nc4Y2RSwgALt25NuMfVYR3wa0bSL55H+vnGpAKjgV3Hz5K/1ZB4RyVRsypTH2LlLW5b+sI/5tWIOgtKyQJvUT7ZG2V9rt+9XMQS0J8ANnPpFP95yXS+4mXRlzcxB3SIexxfZq7tAzltnPzBpTWqqLSzZqlNAvPIcdDvFxuyLNbfGBJyO7WuEg0VohbxVvTxhHiD9qyXRwg
 +hQ2D6lF
 KBYs4jVgOfvpml1xdzW69iTPW+nHI8DYSZCvCLmfU5nM4xG4J6zxcyiMWFmrzcSg2WIYmggJ99rdhHwuXRJxWoZRBCM7AQeFmHvk4zRUjBF3GxZ90eryqCS5hi/tY4uopOc3zKTn0MoGs9HPb0xUkJZiqGtvmT6NmQLVnGeiN2NAAESg7jfX/iSYClwofvyayX/Ui6dmy8saqihQ0PubYxIFp4+gc2/a/al0j
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 09:31:55 -0800
Dave Hansen <dave.hansen@intel.com> wrote:

> On 11/27/26 12:12, Valentin Schneider wrote:
> > So yeah, thoughts welcome here!  
> 
> My first thought is that it's not worth it. Want to skip text patching
> IPIs? Get a Meltdown-free CPU.

Hmm, how does that help?

-- Steve

